const request = require('supertest');
const app = require('../../server');
const pool = require('../../src/infrastructure/config/db');

describe('Pruebas de Integración API REST - /api/productos', () => {
  let tokenAdmin;
  let productoCreadoId;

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

  test('GET /api/productos (200 OK): Debe listar el catálogo público', async () => {
    const res = await request(app).get('/api/productos');
    expect(res.statusCode).toBe(200);
    expect(Array.isArray(res.body)).toBe(true);
  });

  test('GET /api/productos/999 (404 Not Found): Debe responder 404 si el producto no existe', async () => {
    const res = await request(app).get('/api/productos/999');
    expect(res.statusCode).toBe(404);
  });

  test('Caso 6 (Integración CRUD): Debe crear, leer, actualizar y eliminar un producto vía HTTP', async () => {
    // 1. POST - Crear (protegido con JWT)
    const resCrear = await request(app)
      .post('/api/productos')
      .set('Authorization', `Bearer ${tokenAdmin}`)
      .send({
        nombre: 'Monitor Curvo 27 QA',
        categoria_id: 1,
        precio: 1200000,
        descripcion: 'Monitor de prueba creado por Supertest.',
        imagen: 'https://ejemplo.com/monitor.jpg',
        stock: 4
      });

    expect(resCrear.statusCode).toBe(201);
    expect(resCrear.body).toHaveProperty('id');
    productoCreadoId = resCrear.body.id;

    // 2. GET - Consultar por ID (público)
    const resObtener = await request(app).get(`/api/productos/${productoCreadoId}`);
    expect(resObtener.statusCode).toBe(200);
    expect(resObtener.body.nombre).toBe('Monitor Curvo 27 QA');

    // 3. PUT - Actualizar precio (protegido con JWT)
    const resActualizar = await request(app)
      .put(`/api/productos/${productoCreadoId}`)
      .set('Authorization', `Bearer ${tokenAdmin}`)
      .send({ precio: 1150000 });
    expect(resActualizar.statusCode).toBe(200);
    expect(Number(resActualizar.body.precio)).toBe(1150000);

    // 4. DELETE - Eliminar producto de prueba (protegido con JWT)
    const resEliminar = await request(app)
      .delete(`/api/productos/${productoCreadoId}`)
      .set('Authorization', `Bearer ${tokenAdmin}`);
    expect(resEliminar.statusCode).toBe(200);

    // 5. GET - Verificar que ya no existe (404 Not Found)
    const resNoExiste = await request(app).get(`/api/productos/${productoCreadoId}`);
    expect(resNoExiste.statusCode).toBe(404);
  });

  test('Seguridad (401 Unauthorized): Debe rechazar creación de producto sin Token JWT', async () => {
    const res = await request(app)
      .post('/api/productos')
      .send({
        nombre: 'Producto Sin Auth',
        categoria_id: 1,
        precio: 50000,
        stock: 2
      });

    expect(res.statusCode).toBe(401);
  });
});