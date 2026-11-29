/**
 * Pedidos del usuario autenticado.
 * Crear un pedido es una transaccion: descuenta existencias, guarda el
 * encabezado y el detalle. Si algo falla, no se guarda nada.
 */
const express = require('express');
const { sql, getPool } = require('../db');
const { requiereSesion } = require('../middleware/auth');

const router = express.Router();
router.use(requiereSesion);

const redondear = (n) => Math.round(n * 100) / 100;

function generarFolio() {
  const f = new Date();
  const fecha = `${f.getFullYear()}${String(f.getMonth() + 1).padStart(2, '0')}${String(f.getDate()).padStart(2, '0')}`;
  const azar = Math.floor(1000 + Math.random() * 9000);
  return `AB-${fecha}-${azar}`;
}

// POST /api/pedidos   body: { items: [{ productoId, cantidad }] }
router.post('/', async (req, res, next) => {
  const entrada = Array.isArray(req.body.items) ? req.body.items : [];

  // Valida y junta productos repetidos.
  const cantidades = new Map();
  for (const item of entrada) {
    const productoId = parseInt(item.productoId, 10);
    const cantidad = parseInt(item.cantidad, 10);
    if (!productoId || !cantidad || cantidad < 1 || cantidad > 99) {
      return res.status(400).json({ mensaje: 'El pedido contiene productos o cantidades inválidas.' });
    }
    cantidades.set(productoId, (cantidades.get(productoId) || 0) + cantidad);
  }
  if (cantidades.size === 0) {
    return res.status(400).json({ mensaje: 'El carrito está vacío.' });
  }

  const pool = await getPool().catch((e) => { next(e); return null; });
  if (!pool) return undefined;

  const tx = new sql.Transaction(pool);
  try {
    await tx.begin();
    const lineas = [];

    for (const [productoId, cantidad] of cantidades) {
      // Descuenta existencias solo si alcanzan; la condicion evita ventas de mas.
      const r = await new sql.Request(tx)
        .input('id', sql.Int, productoId)
        .input('cantidad', sql.Int, cantidad)
        .query(`UPDATE Productos SET Existencias = Existencias - @cantidad
                OUTPUT INSERTED.Nombre, INSERTED.Precio, INSERTED.Descuento
                WHERE Id = @id AND Activo = 1 AND Existencias >= @cantidad`);

      if (r.recordset.length === 0) {
        const nombre = await new sql.Request(tx)
          .input('id', sql.Int, productoId)
          .query('SELECT Nombre FROM Productos WHERE Id = @id');
        await tx.rollback();
        const que = nombre.recordset[0] ? nombre.recordset[0].Nombre : 'un producto';
        return res.status(409).json({ mensaje: `No hay existencias suficientes de ${que}.` });
      }

      const p = r.recordset[0];
      const precioUnitario = redondear(Number(p.Precio) * (1 - Number(p.Descuento) / 100));
      lineas.push({ productoId, cantidad, precioUnitario, subtotal: redondear(precioUnitario * cantidad) });
    }

    const total = redondear(lineas.reduce((s, l) => s + l.subtotal, 0));
    const folio = generarFolio();

    const pedido = await new sql.Request(tx)
      .input('usuarioId', sql.Int, req.usuario.id)
      .input('folio', sql.NVarChar(30), folio)
      .input('total', sql.Decimal(12, 2), total)
      .query(`INSERT INTO Pedidos (UsuarioId, Folio, Total)
              OUTPUT INSERTED.Id, INSERTED.Folio, INSERTED.Total, INSERTED.Fecha, INSERTED.Estado
              VALUES (@usuarioId, @folio, @total)`);
    const cab = pedido.recordset[0];

    for (const l of lineas) {
      await new sql.Request(tx)
        .input('pedidoId', sql.Int, cab.Id)
        .input('productoId', sql.Int, l.productoId)
        .input('cantidad', sql.Int, l.cantidad)
        .input('precio', sql.Decimal(10, 2), l.precioUnitario)
        .input('subtotal', sql.Decimal(12, 2), l.subtotal)
        .query(`INSERT INTO PedidoDetalle (PedidoId, ProductoId, Cantidad, PrecioUnitario, Subtotal)
                VALUES (@pedidoId, @productoId, @cantidad, @precio, @subtotal)`);
    }

    await tx.commit();
    return res.status(201).json({
      pedido: {
        id: cab.Id,
        folio: cab.Folio,
        total: Number(cab.Total),
        fecha: cab.Fecha,
        estado: cab.Estado,
        articulos: lineas.reduce((s, l) => s + l.cantidad, 0),
      },
    });
  } catch (error) {
    try { await tx.rollback(); } catch (_) { /* la transaccion ya estaba cerrada */ }
    return next(error);
  }
});

// GET /api/pedidos  (historial del usuario)
router.get('/', async (req, res, next) => {
  try {
    const pool = await getPool();
    const r = await pool.request()
      .input('usuarioId', sql.Int, req.usuario.id)
      .query(`SELECT p.Id, p.Folio, p.Total, p.Fecha, p.Estado,
                     ISNULL((SELECT SUM(d.Cantidad) FROM PedidoDetalle d WHERE d.PedidoId = p.Id), 0) AS Articulos
              FROM Pedidos p WHERE p.UsuarioId = @usuarioId ORDER BY p.Fecha DESC`);
    res.json({
      pedidos: r.recordset.map((p) => ({
        id: p.Id, folio: p.Folio, total: Number(p.Total), fecha: p.Fecha, estado: p.Estado, articulos: p.Articulos,
      })),
    });
  } catch (error) {
    next(error);
  }
});

module.exports = router;
