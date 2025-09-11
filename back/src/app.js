const express = require('express');
const cors = require('cors');
const path = require('path');
const app = express('');

//Middlewares
app.use(cors());
app.use(express.json({limit: '50mb'}));
app.use(express.urlencoded({extended: true, limit: '50mb'}));

//Rutas
app.use('/api/categorias', require('./routes/categorias.routes'));
app.use('/api/usuarios', require('./routes/usuarios.routes'));
app.use('/api/libros', require('./routes/libros.routes'));
app.use('/api/ejemplares', require('./routes/ejemplares.routes'));
app.use('/api/prestamos', require('./routes/prestamos.routes'));

module.exports = app;