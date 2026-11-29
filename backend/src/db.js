/**
 * Conexion a SQL Server.
 * Se usa un pool de conexiones que se crea la primera vez que se necesita y
 * se reutiliza en todas las peticiones.
 */
const sql = require('mssql');

const opciones = {
  encrypt: false,              // conexion local sin TLS
  trustServerCertificate: true,
  enableArithAbort: true,
  useUTC: false,               // las fechas DATETIME2 se interpretan en hora local
};

const config = {
  server: process.env.DB_SERVER || 'localhost',
  database: process.env.DB_NAME || 'AbarrotesExpress',
  user: process.env.DB_USER,
  password: process.env.DB_PASSWORD,
  options: opciones,
  pool: { max: 10, min: 0, idleTimeoutMillis: 30000 },
  connectionTimeout: 10000,
};

if (process.env.DB_INSTANCE) {
  // Instancia con nombre (por ejemplo SQLEXPRESS): requiere el servicio SQL Server Browser.
  opciones.instanceName = process.env.DB_INSTANCE;
} else {
  config.port = parseInt(process.env.DB_PORT || '1433', 10);
}

let poolPromise = null;

/** Devuelve el pool de conexiones, creandolo si hace falta. */
function getPool() {
  if (!poolPromise) {
    poolPromise = new sql.ConnectionPool(config).connect().catch((error) => {
      poolPromise = null; // permite reintentar en la siguiente peticion
      throw error;
    });
  }
  return poolPromise;
}

module.exports = { sql, getPool };
