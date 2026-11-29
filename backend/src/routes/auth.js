/**
 * Registro e inicio de sesion.
 * Las contrasenas se guardan con hash bcrypt; nunca en texto plano.
 */
const express = require('express');
const bcrypt = require('bcryptjs');
const jwt = require('jsonwebtoken');
const { sql, getPool } = require('../db');
const { requiereSesion } = require('../middleware/auth');

const router = express.Router();
const REGEX_CORREO = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

function crearToken(usuario) {
  return jwt.sign({ id: usuario.Id, correo: usuario.Correo }, process.env.JWT_SECRET, {
    expiresIn: process.env.JWT_EXPIRA || '7d',
  });
}

function usuarioPublico(fila) {
  return { id: fila.Id, nombre: fila.Nombre, apellido: fila.Apellido, correo: fila.Correo };
}

// POST /api/auth/registro
router.post('/registro', async (req, res, next) => {
  try {
    const nombre = String(req.body.nombre || '').trim();
    const apellido = String(req.body.apellido || '').trim();
    const correo = String(req.body.correo || '').trim().toLowerCase();
    const password = String(req.body.password || '');

    if (!nombre || !apellido) {
      return res.status(400).json({ mensaje: 'Escribe tu nombre y apellido.' });
    }
    if (!REGEX_CORREO.test(correo)) {
      return res.status(400).json({ mensaje: 'Escribe un correo electrónico válido.' });
    }
    if (password.length < 6) {
      return res.status(400).json({ mensaje: 'La contraseña debe tener al menos 6 caracteres.' });
    }

    const pool = await getPool();
    const existe = await pool.request()
      .input('correo', sql.NVarChar(120), correo)
      .query('SELECT Id FROM Usuarios WHERE Correo = @correo');
    if (existe.recordset.length > 0) {
      return res.status(409).json({ mensaje: 'Ya existe una cuenta con ese correo.' });
    }

    const hash = await bcrypt.hash(password, 10);
    const resultado = await pool.request()
      .input('nombre', sql.NVarChar(60), nombre)
      .input('apellido', sql.NVarChar(60), apellido)
      .input('correo', sql.NVarChar(120), correo)
      .input('hash', sql.NVarChar(100), hash)
      .query(`INSERT INTO Usuarios (Nombre, Apellido, Correo, PasswordHash)
              OUTPUT INSERTED.Id, INSERTED.Nombre, INSERTED.Apellido, INSERTED.Correo
              VALUES (@nombre, @apellido, @correo, @hash)`);

    const usuario = resultado.recordset[0];
    return res.status(201).json({ token: crearToken(usuario), usuario: usuarioPublico(usuario) });
  } catch (error) {
    if (error.number === 2627 || error.number === 2601) {
      return res.status(409).json({ mensaje: 'Ya existe una cuenta con ese correo.' });
    }
    return next(error);
  }
});

// POST /api/auth/login
router.post('/login', async (req, res, next) => {
  try {
    const correo = String(req.body.correo || '').trim().toLowerCase();
    const password = String(req.body.password || '');

    if (!correo || !password) {
      return res.status(400).json({ mensaje: 'Escribe tu correo y contraseña.' });
    }

    const pool = await getPool();
    const resultado = await pool.request()
      .input('correo', sql.NVarChar(120), correo)
      .query('SELECT Id, Nombre, Apellido, Correo, PasswordHash FROM Usuarios WHERE Correo = @correo');

    const usuario = resultado.recordset[0];
    const valido = usuario && (await bcrypt.compare(password, usuario.PasswordHash));
    if (!valido) {
      return res.status(401).json({ mensaje: 'Correo o contraseña incorrectos.' });
    }
    return res.json({ token: crearToken(usuario), usuario: usuarioPublico(usuario) });
  } catch (error) {
    return next(error);
  }
});

// GET /api/auth/me  (requiere token)
router.get('/me', requiereSesion, async (req, res, next) => {
  try {
    const pool = await getPool();
    const resultado = await pool.request()
      .input('id', sql.Int, req.usuario.id)
      .query('SELECT Id, Nombre, Apellido, Correo FROM Usuarios WHERE Id = @id');
    if (resultado.recordset.length === 0) {
      return res.status(401).json({ mensaje: 'La cuenta ya no existe.' });
    }
    return res.json({ usuario: usuarioPublico(resultado.recordset[0]) });
  } catch (error) {
    return next(error);
  }
});

module.exports = router;
