require('dotenv').config();
const express = require('express');
const { Pool } = require('pg');

const app = express();
app.use(express.json());

// Configurar pool de conexiones
const pool = new Pool({
  user: process.env.DB_USER,
  host: process.env.DB_HOST,
  database: process.env.DB_NAME,
  password: process.env.DB_PASSWORD,
  port: process.env.DB_PORT
});

// Verificar conexión a DB
pool.connect((err) => {
  if (err) {
    console.error('Error de conexión:', err.stack);
  } else {
    console.log('Conectado a PostgreSQL');
  }
});

// --- ENDPOINTS PARA USUARIOS ---

// Crear usuario
app.post('/users', async (req, res) => {
  const { email, password, full_name, role } = req.body;
  
  try {
    const result = await pool.query(
      `INSERT INTO users (email, password, full_name, role) 
       VALUES ($1, $2, $3, $4) 
       RETURNING *`,
      [email, password, full_name, role]
    );
    res.status(201).json(result.rows[0]);
  } catch (err) {
    res.status(400).json({ error: err.message });
  }
});

// Obtener todos los usuarios
app.get('/users', async (req, res) => {
  try {
    const result = await pool.query('SELECT * FROM users');
    res.json(result.rows);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// Actualizar usuario
app.put('/users/:id', async (req, res) => {
  const { id } = req.params;
  const { email, full_name } = req.body;
  
  try {
    const result = await pool.query(
      `UPDATE users 
       SET email = $1, full_name = $2 
       WHERE user_id = $3 
       RETURNING *`,
      [email, full_name, id]
    );
    res.json(result.rows[0]);
  } catch (err) {
    res.status(400).json({ error: err.message });
  }
});

// Eliminar usuario
app.delete('/users/:id', async (req, res) => {
  const { id } = req.params;
  
  try {
    await pool.query('DELETE FROM users WHERE user_id = $1', [id]);
    res.status(204).send();
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// Ruta básica para el endpoint raíz
app.get('/', (req, res) => {
  res.send('¡API de DiplomaHub funcionando correctamente!');
});

// Iniciar servidor
const PORT = process.env.PORT || 3000;
app.listen(PORT, () => {
  console.log(`Servidor escuchando en http://localhost:${PORT}`);
});