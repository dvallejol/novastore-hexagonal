const request = require('supertest');
const app = require('../../server');
const pool = require('../../src/infrastructure/config/db');

describe('Pruebas de Integración API REST - /api/auth', () => {
  afterAll(async () => {
    await pool.end();
  });

  test('QA-02 (Éxito 200): Debe autenticar al administrador y retornar token JWT con rol_id = 1', async () => {
    const res = await request(app)
      .post('/api/auth/login')
      .send({
        email: 'admin@novastore.com',
        password: 'admin123'
      });

    expect(res.statusCode).toBe(200);
    expect(res.body).toHaveProperty('token');
    expect(res.body.usuario).toBeDefined();
    expect(res.body.usuario.rol_id).toBe(1);
  });

  test('QA-03 (Error 401): Debe rechazar login con contraseña incorrecta', async () => {
    const res = await request(app)
      .post('/api/auth/login')
      .send({
        email: 'admin@novastore.com',
        password: 'clave_incorrecta_123'
      });

    expect(res.statusCode).toBe(401);
    expect(res.body).toHaveProperty('error');
  });

  test('Validación (Error 400): Debe rechazar login sin correo o contraseña', async () => {
    const res = await request(app)
      .post('/api/auth/login')
      .send({});

    expect(res.statusCode).toBe(400);
    expect(res.body).toHaveProperty('error');
  });
});