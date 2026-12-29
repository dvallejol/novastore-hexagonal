const request = require('supertest');
const app = require('../../server');
const pool = require('../../src/infrastructure/config/db');

describe('Pruebas de Integración API REST - /api/pedidos', () => {
  let tokenAdmin;

  beforeAll(async () => {
    const resLogin = await request(app)
      .post('/api/auth/login')
      .send({
        email: 'admin@novastore.com',
        password: 'admin123'
      });

    expect(resLogin.statusCode).toBe(200);
    tokenAdmin = resLogin.body.token;
  });

  afterAll(async () => {
    await pool.end();
  });

  test('QA-09 (Error 400): Debe rechazar un pedido con stock insuficiente y proteger el inventario', async () => {
    const res = await request(app)
      .post('/api/pedidos')
      .set('Authorization', `Bearer ${tokenAdmin}`)
      .send({
        usuario_id: 2,
        nombre_cliente: 'Cliente Prueba',
        email_cliente: 'cliente@novastore.com',
        items: [
          { producto_id: 4, cantidad: 999, precio_unitario: 95000 }
        ]
      });

    expect(res.statusCode).toBe(400);
    expect(res.body.error.toLowerCase()).toContain('stock');
  });

  test('Seguridad (401 Unauthorized): Debe rechazar creación de pedido sin Token JWT', async () => {
    const res = await request(app)
      .post('/api/pedidos')
      .send({
        usuario_id: 2,
        nombre_cliente: 'Cliente Prueba',
        email_cliente: 'cliente@novastore.com',
        items: [
          { producto_id: 4, cantidad: 1, precio_unitario: 95000 }
        ]
      });

    expect(res.statusCode).toBe(401);
  });
});