-- =====================================================================
-- NovaStore Hexagonal — Base de Datos Relacional (MySQL 8.0)
-- Proyecto: CUN — Desarrollo Web (Grupo 54497 / Ficha 56606)
-- Autores: Diego Vallejo Llano & Johanna Andrea Camacho Téllez
-- =====================================================================

CREATE DATABASE IF NOT EXISTS novastore_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE novastore_db;

-- ---------------------------------------------------------------------
-- 1. Tabla: usuarios (Autenticación JWT y Control de Roles)
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS usuarios (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(120) NOT NULL,
  email VARCHAR(150) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  rol ENUM('ADMIN', 'CLIENTE') NOT NULL DEFAULT 'CLIENTE',
  telefono VARCHAR(25) DEFAULT NULL,
  creado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  actualizado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------------
-- 2. Tabla: productos (Catálogo e Inventario CRUD)
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS productos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(150) NOT NULL,
  descripcion TEXT,
  categoria VARCHAR(80) NOT NULL,
  precio DECIMAL(12, 2) NOT NULL CHECK (precio >= 0),
  stock INT NOT NULL DEFAULT 0 CHECK (stock >= 0),
  imagen_url VARCHAR(500) DEFAULT NULL,
  activo TINYINT(1) NOT NULL DEFAULT 1,
  creado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  actualizado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------------
-- 3. Tabla: pedidos (Órdenes, Cupón NOVA10, IVA 19% y NovaPay Sandbox)
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS pedidos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  usuario_id INT NOT NULL,
  subtotal DECIMAL(12, 2) NOT NULL DEFAULT 0.00,
  cupon_aplicado VARCHAR(30) DEFAULT NULL,
  descuento DECIMAL(12, 2) NOT NULL DEFAULT 0.00,
  iva DECIMAL(12, 2) NOT NULL DEFAULT 0.00,
  total DECIMAL(12, 2) NOT NULL DEFAULT 0.00,
  metodo_pago ENUM('NEQUI', 'PSE', 'TARJETA') NOT NULL DEFAULT 'NEQUI',
  estado ENUM('PENDIENTE', 'PAGADO', 'ENVIADO', 'ENTREGADO', 'CANCELADO') NOT NULL DEFAULT 'PAGADO',
  referencia_pago VARCHAR(100) DEFAULT NULL,
  telefono_whatsapp VARCHAR(25) DEFAULT NULL,
  creado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_pedidos_usuario
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------------
-- 4. Tabla: detalle_pedidos (Líneas de producto por cada orden)
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS detalle_pedidos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  pedido_id INT NOT NULL,
  producto_id INT NOT NULL,
  cantidad INT NOT NULL CHECK (cantidad > 0),
  precio_unitario DECIMAL(12, 2) NOT NULL CHECK (precio_unitario >= 0),
  subtotal_linea DECIMAL(12, 2) NOT NULL CHECK (subtotal_linea >= 0),
  CONSTRAINT fk_detalle_pedido
    FOREIGN KEY (pedido_id) REFERENCES pedidos(id)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_detalle_producto
    FOREIGN KEY (producto_id) REFERENCES productos(id)
    ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =====================================================================
-- DATOS INICIALES (SEED)
-- Nota: Las contraseñas deben generarse con bcryptjs desde el backend
-- o mediante el endpoint POST /api/auth/register en producción.
-- =====================================================================

-- Productos de ejemplo para el catálogo inicial
INSERT INTO productos (nombre, descripcion, categoria, precio, stock, imagen_url, activo) VALUES
  ('Laptop NovaBook Pro 14"', 'Procesador Intel Core i7, 16GB RAM, SSD 512GB, pantalla Full HD.', 'Tecnología', 3299000.00, 12, 'https://via.placeholder.com/400x300?text=NovaBook+Pro', 1),
  ('Auriculares Bluetooth ANC', 'Cancelación activa de ruido, 30 horas de batería, carga rápida USB-C.', 'Tecnología', 249900.00, 35, 'https://via.placeholder.com/400x300?text=Auriculares+ANC', 1),
  ('Teclado Mecánico RGB', 'Switches táctiles, retroiluminación personalizable y conexión desmontable.', 'Accesorios', 189900.00, 20, 'https://via.placeholder.com/400x300?text=Teclado+RGB', 1),
  ('Mouse Inalámbrico Ergonómico', 'Sensor óptico de alta precisión 4000 DPI, diseño silencioso.', 'Accesorios', 89900.00, 40, 'https://via.placeholder.com/400x300?text=Mouse+Ergonomico', 1),
  ('Morral Ejecutivo Antirrobo', 'Compartimento acolchado para portátil hasta 15.6", puerto USB externo.', 'Accesorios', 139900.00, 25, 'https://via.placeholder.com/400x300?text=Morral+Ejecutivo', 1),
  ('Monitor 27" IPS 75Hz', 'Resolución Full HD, marcos ultradelgados, puertos HDMI y DisplayPort.', 'Tecnología', 799000.00, 10, 'https://via.placeholder.com/400x300?text=Monitor+27+IPS', 1);