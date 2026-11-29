/**
 * Servidor de la API de Abarrotes Express.
 * Flutter -> esta API (Express) -> SQL Server.
 */
require('dotenv').config();

const express = require('express');
const cors = require('cors');
const { getPool } = require('./db');

if (!process.env.JWT_SECRET) {
  console.error('Falta JWT_SECRET en el archivo .env. Copia .env.example como .env y complétalo.');
  process.exit(1);
}

const app = express();
app.use(cors());
app.use(express.json());

// Imagenes de los productos (archivos PNG en backend/imagenes).
app.use('/imagenes', express.static(require('path').join(__dirname, '..', 'imagenes')));

// Comprueba que la API y la base de datos responden.
app.get('/api/salud', async (req, res) => {
  try {
    const pool = await getPool();
    const r = await pool.request().query('SELECT DB_NAME() AS base, COUNT(*) AS productos FROM Productos');
    res.json({ api: 'ok', baseDeDatos: r.recordset[0].base, productos: r.recordset[0].productos });
  } catch (error) {
    res.status(500).json({ api: 'ok', baseDeDatos: 'sin conexión', detalle: error.message });
  }
});

app.use('/api/auth', require('./routes/auth'));
app.use('/api', require('./routes/productos'));
app.use('/api/pedidos', require('./routes/pedidos'));

app.use((req, res) => res.status(404).json({ mensaje: 'Ruta no encontrada.' }));

// Manejo central de errores: no se filtran detalles internos al cliente.
app.use((error, req, res, next) => { // eslint-disable-line no-unused-vars
  console.error('Error:', error.message);
  const sinBase = ['ESOCKET', 'ELOGIN', 'ETIMEOUT', 'ECONNCLOSED'].includes(error.code);
  res.status(500).json({
    mensaje: sinBase
      ? 'No se pudo conectar con la base de datos. Revisa SQL Server y el archivo .env.'
      : 'Ocurrió un error en el servidor.',
  });
});

const puerto = parseInt(process.env.PORT || '3000', 10);
app.listen(puerto, '0.0.0.0', async () => {
  console.log(`API escuchando en http://localhost:${puerto}`);
  try {
    await getPool();
    console.log('Conexión con SQL Server establecida.');
  } catch (error) {
    console.error(`No se pudo conectar con SQL Server: ${error.message}`);
  }
});
