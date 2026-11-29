/** Catalogo de productos y categorias (lectura). */
const express = require('express');
const { sql, getPool } = require('../db');

const router = express.Router();

const SELECT_PRODUCTO = `
  SELECT p.Id, p.CategoriaId, c.Nombre AS Categoria, p.Nombre, p.Descripcion, p.Marca,
         p.Precio, p.Descuento, p.Existencias, p.Calificacion, p.ImagenUrl
  FROM Productos p
  INNER JOIN Categorias c ON c.Id = p.CategoriaId`;

function productoJson(f) {
  return {
    id: f.Id,
    categoriaId: f.CategoriaId,
    categoria: f.Categoria,
    nombre: f.Nombre,
    descripcion: f.Descripcion,
    marca: f.Marca,
    precio: Number(f.Precio),
    descuento: Number(f.Descuento),
    existencias: f.Existencias,
    calificacion: Number(f.Calificacion),
    imagenUrl: f.ImagenUrl || '',
  };
}

// GET /api/categorias
router.get('/categorias', async (req, res, next) => {
  try {
    const pool = await getPool();
    const r = await pool.request().query('SELECT Id, Nombre FROM Categorias ORDER BY Nombre');
    res.json({ categorias: r.recordset.map((c) => ({ id: c.Id, nombre: c.Nombre })) });
  } catch (error) {
    next(error);
  }
});

// GET /api/productos?categoria=<id>&q=<texto>
router.get('/productos', async (req, res, next) => {
  try {
    const pool = await getPool();
    const consulta = pool.request();
    let where = 'WHERE p.Activo = 1';

    if (req.query.categoria) {
      consulta.input('categoria', sql.Int, parseInt(req.query.categoria, 10) || 0);
      where += ' AND p.CategoriaId = @categoria';
    }
    if (req.query.q) {
      consulta.input('q', sql.NVarChar(100), `%${String(req.query.q).trim()}%`);
      where += ' AND (p.Nombre LIKE @q OR p.Marca LIKE @q OR c.Nombre LIKE @q)';
    }

    const r = await consulta.query(`${SELECT_PRODUCTO} ${where} ORDER BY p.Nombre`);
    res.json({ productos: r.recordset.map(productoJson) });
  } catch (error) {
    next(error);
  }
});

// GET /api/productos/:id  (incluye las especificaciones)
router.get('/productos/:id', async (req, res, next) => {
  try {
    const id = parseInt(req.params.id, 10);
    if (!id) return res.status(400).json({ mensaje: 'Identificador de producto inválido.' });

    const pool = await getPool();
    const producto = await pool.request()
      .input('id', sql.Int, id)
      .query(`${SELECT_PRODUCTO} WHERE p.Id = @id AND p.Activo = 1`);
    if (producto.recordset.length === 0) {
      return res.status(404).json({ mensaje: 'Producto no encontrado.' });
    }

    const specs = await pool.request()
      .input('id', sql.Int, id)
      .query('SELECT Nombre, Valor FROM ProductoEspecificaciones WHERE ProductoId = @id ORDER BY Orden');

    res.json({
      producto: {
        ...productoJson(producto.recordset[0]),
        especificaciones: specs.recordset.map((s) => ({ nombre: s.Nombre, valor: s.Valor })),
      },
    });
  } catch (error) {
    next(error);
  }
});

module.exports = router;
