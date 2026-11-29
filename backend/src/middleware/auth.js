/**
 * Middleware de autenticacion: valida el token JWT del encabezado
 * "Authorization: Bearer <token>" y deja los datos en req.usuario.
 */
const jwt = require('jsonwebtoken');

function requiereSesion(req, res, next) {
  const encabezado = req.headers.authorization || '';
  const [tipo, token] = encabezado.split(' ');

  if (tipo !== 'Bearer' || !token) {
    return res.status(401).json({ mensaje: 'Debes iniciar sesión.' });
  }
  try {
    const datos = jwt.verify(token, process.env.JWT_SECRET);
    req.usuario = { id: datos.id, correo: datos.correo };
    return next();
  } catch (error) {
    return res.status(401).json({ mensaje: 'Tu sesión expiró. Inicia sesión de nuevo.' });
  }
}

module.exports = { requiereSesion };
