<div align="center">

# 🛒 NovaStore Hexagonal
### Plataforma E-Commerce Full-Stack con Arquitectura Hexagonal (Puertos y Adaptadores)

[![Node.js](https://img.shields.io/badge/Node.js-18%2B-339933?style=for-the-badge&logo=nodedotjs&logoColor=white)](https://nodejs.org/)
[![Express](https://img.shields.io/badge/Express-4.x-000000?style=for-the-badge&logo=express&logoColor=white)](https://expressjs.com/)
[![React](https://img.shields.io/badge/React-18-61DAFB?style=for-the-badge&logo=react&logoColor=black)](https://es.react.dev/)
[![Vite](https://img.shields.io/badge/Vite-5.x-646CFF?style=for-the-badge&logo=vite&logoColor=white)](https://vitejs.dev/)
[![MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1?style=for-the-badge&logo=mysql&logoColor=white)](https://www.mysql.com/)
[![Architecture](https://img.shields.io/badge/Arquitectura-Hexagonal-blueviolet?style=for-the-badge)](#-arquitectura-del-sistema)
[![Jest](https://img.shields.io/badge/QA-Jest%20%2B%20Supertest%20(5%20Suites%20%7C%2014%20Tests)-2E7D32?style=for-the-badge&logo=jest&logoColor=white)](#-aseguramiento-de-calidad-qa--jest-supertest-y-postman)

<p>
  <strong>NovaStore Hexagonal</strong> es una plataforma de comercio electrónico Full-Stack desarrollada bajo el patrón de <strong>Arquitectura Hexagonal (Puertos y Adaptadores)</strong> y metodología ágil <strong>Scrum</strong>. Permite explorar un catálogo dinámico, gestionar carritos con cupón <code>NOVA10</code> e <strong>IVA (19 %)</strong>, simular pagos en <strong>NovaPay Sandbox</strong> con comprobante automático vía <strong>WhatsApp</strong> y administrar el negocio desde un <strong>Dashboard BI</strong>.
</p>

**[📋 Tablero Scrum](https://github.com/users/dvallejol/projects/3)** · **[🎥 Demo en YouTube](http://www.youtube.com/watch?v=SjFLY0nlWN8)** · **[🚀 Instalación Local](#-instalación-completa-en-entorno-local)** · **[📡 API REST](#-endpoints-de-la-api-rest)**

</div>

> **Proyecto académico:** Corporación Unificada Nacional de Educación Superior (**CUN**) — Ingeniería de Sistemas (*Desarrollo Web*, Grupo `54497` / Ficha `56606`).

---

## 📋 Tabla de Contenidos

- [✨ Características Principales](#-características-principales)
- [🏗️ Arquitectura del Sistema](#-arquitectura-del-sistema)
- [📁 Estructura del Proyecto](#-estructura-del-proyecto)
- [🛠️ Stack Tecnológico](#-stack-tecnológico)
- [🚀 Instalación Completa en Entorno Local](#-instalación-completa-en-entorno-local)
  - [1. Prerrequisitos](#1-prerrequisitos)
  - [2. Clonar el Repositorio](#2-clonar-el-repositorio)
  - [3. Instalación y Configuración de MySQL Local](#3-instalación-y-configuración-de-mysql-local)
  - [4. Instalación y Ejecución del Backend](#4-instalación-y-ejecución-del-backend)
  - [5. Instalación y Ejecución del Frontend](#5-instalación-y-ejecución-del-frontend)
- [🔐 Variables de Entorno](#-variables-de-entorno)
- [📡 Endpoints de la API REST](#-endpoints-de-la-api-rest)
- [🧪 Aseguramiento de Calidad (QA) — Jest, Supertest y Postman](#-aseguramiento-de-calidad-qa--jest-supertest-y-postman)
- [🚢 Despliegue en Producción](#-despliegue-en-producción)
- [👥 Autores y Roles](#-autores-y-roles)

---

## ✨ Características Principales

- [x] **Arquitectura Hexagonal en el Backend:** Separación estricta entre `domain` (entidades y reglas puras), `application` (casos de uso y puertos) e `infrastructure` (controladores Express, middlewares y adaptadores MySQL).
- [x] **Autenticación JWT y Control de Roles:** Gestión de sesiones *stateless* con contraseñas cifradas (`bcryptjs`) y permisos diferenciados entre **`ADMIN`** y **`CLIENTE`**.
- [x] **Tienda Interactiva y Carrito Dinámico:** Búsqueda en tiempo real, filtros por categoría, validación del cupón promocional **`NOVA10`** (10 % de descuento) y cálculo automático de **IVA (19 %)**.
- [x] **Pasarela de Pagos NovaPay Sandbox:** Simulación de checkout con soporte para **Nequi**, **PSE** y **Tarjeta de Crédito/Débito**.
- [x] **Comprobante Automático por WhatsApp:** Generación de enlace `wa.me` pre-formateado con el resumen de la orden, método de pago y desglose de valores.
- [x] **Dashboard BI y CRUD de Inventario:** Panel administrativo protegido con gráficas interactivas (`recharts`) que muestran KPIs y evolución de ventas mensuales (febrero – diciembre 2026).

---

## 🏗️ Arquitectura del Sistema

```mermaid
%%{init: {'theme': 'base', 'themeVariables': { 'fontSize': '14px', 'fontFamily': 'Segoe UI, Arial, sans-serif' }}}%%
flowchart TB
    Client["🖥️ <b>CLIENTE WEB</b><br/>React + Vite SPA<br/>Catalogo • Carrito • Checkout • Admin BI"]

    subgraph BACKEND ["⚙️ Backend Hexagonal (Node.js + Express)"]
        direction TB
        In["🌐 <b>Adaptadores de Entrada</b><br/>Rutas Express • Controladores<br/>Middleware JWT (Roles)"]
        App["🧩 <b>Capa de Aplicación</b><br/>Casos de Uso<br/>Puertos (Interfaces)"]
        Domain["🧠 <b>Capa de Dominio (Pura)</b><br/>Entidades: Product, Order, User<br/>Reglas: NOVA10 (10%) • IVA (19%)"]
        Out["🔌 <b>Adaptadores de Salida</b><br/>MySQLRepository (mysql2)<br/>NovaPay Sandbox"]
    end

    DB[("🗄️ <b>MySQL 8.0</b><br/>usuarios • productos<br/>pedidos • detalle_pedidos")]

    Client -->|"HTTP / JSON (Bearer JWT)"| In
    In --> App
    App --> Domain
    App --> Out
    Out -->|"SQL (TCP/IP)"| DB

    style Client fill:#E3F2FD,stroke:#1565C0,stroke-width:2px,color:#0D47A1
    style In fill:#EDE7F6,stroke:#5E35B1,stroke-width:2px,color:#311B92
    style App fill:#F3E5F5,stroke:#8E24AA,stroke-width:2px,color:#4A148C
    style Domain fill:#E8F5E9,stroke:#2E7D32,stroke-width:2px,color:#1B5E20
    style Out fill:#FFF3E0,stroke:#EF6C00,stroke-width:2px,color:#E65100
    style DB fill:#ECEFF1,stroke:#455A64,stroke-width:2px,color:#263238
    style BACKEND fill:#FAFAFA,stroke:#BDBDBD,stroke-width:1px,stroke-dasharray: 5 5
```

> [!NOTE]
> **Regla de Dependencia:** Las capas externas (`infrastructure`) dependen de las internas (`application` y `domain`), pero el **Dominio** no depende de Express, React ni MySQL. Esto facilita las pruebas automatizadas con Jest y el intercambio de tecnologías.

---

## 📁 Estructura del Proyecto

```text
novastore-hexagonal/
├── backend/                          # API REST en Node.js + Express (Arquitectura Hexagonal)
│   ├── src/
│   │   ├── domain/                   # Entidades puras y reglas de negocio
│   │   ├── application/              # Casos de uso y puertos (interfaces)
│   │   └── infrastructure/           # Controladores HTTP, middlewares y adaptadores MySQL
│   ├── tests/                        # Suites de pruebas automatizadas (Jest + Supertest)
│   ├── .env.example                  # Plantilla de variables de entorno del backend
│   ├── package.json
│   └── server.js                     # Punto de entrada del servidor (Puerto 8080)
│
├── database/                         # Scripts de base de datos relacional
│   └── novastore.sql                 # Esquema DDL (tablas, PK/FK) y datos iniciales (seed)
│
└── frontend/                         # Single Page Application en React + Vite
    ├── src/
    │   ├── assets/                   # Recursos estáticos e imágenes
    │   ├── components/               # Componentes reutilizables y modal NovaPay Sandbox
    │   ├── context/                  # Estado global (AuthContext.jsx, CartContext.jsx)
    │   ├── pages/                    # Vistas (Admin, Cart, Catalog, Login, MisPedidos)
    │   ├── services/                 # Cliente centralizado para consumir la API (api.js)
    │   ├── App.css
    │   └── App.jsx
    ├── .env.example                  # Plantilla de variables de entorno del frontend
    └── package.json
```

---

## 🛠️ Stack Tecnológico

| Capa | Tecnologías y Librerías |
| :--- | :--- |
| **Frontend** | React 18, Vite, React Router DOM, React Context API, `recharts` (Gráficas BI), CSS3 |
| **Backend** | Node.js, Express, `jsonwebtoken` (JWT), `bcryptjs`, `cors`, `dotenv` |
| **Base de Datos** | MySQL 8.0, `mysql2` (Pool de promesas y consultas preparadas) |
| **QA y Pruebas** | **Jest**, **Supertest** (5 suites / 14 pruebas automatizadas), **Postman** (10 escenarios funcionales) |
| **DevOps y Despliegue** | Git, GitHub (`main`, `feature/frontend-ui`, `feature/backend-hexagonal`), GitHub Projects, Hostinger |

---

## 🚀 Instalación Completa en Entorno Local

### 1. Prerrequisitos
- **Node.js** (`v18.x` o superior) y **npm**
- **MySQL Server** (`v8.0`) — mediante **MySQL Workbench** o **XAMPP** (incluye MySQL y phpMyAdmin)
- **Git**

### 2. Clonar el Repositorio
```bash
git clone [https://github.com/dvallejol/novastore-hexagonal.git](https://github.com/dvallejol/novastore-hexagonal.git)
cd novastore-hexagonal
```

### 3. Instalación y Configuración de MySQL Local

> 📄 **Script SQL del repositorio:** [`database/novastore.sql`](database/novastore.sql) — Contiene el esquema relacional completo (`usuarios`, `productos`, `pedidos`, `detalle_pedidos`), llaves foráneas, restricciones y **datos semilla (seed)** para probar de inmediato el catálogo, login, checkout y Dashboard BI.

1. **Inicia el servicio MySQL:**
   - **XAMPP:** Abre el *XAMPP Control Panel* y pulsa **`Start`** en **`MySQL`** (puerto `3306`).
   - **MySQL Installer / Workbench:** Verifica que el servicio `MySQL80` esté en ejecución (*Running*).

2. **Crea la base de datos e importa `database/novastore.sql`:**

<details>
<summary><b>Opción 1: MySQL Workbench (Recomendado)</b></summary>

1. Conéctate a tu instancia local (`localhost:3306`, usuario `root`).
2. Ejecuta en una pestaña SQL:
   ```sql
   CREATE DATABASE IF NOT EXISTS novastore_db
   CHARACTER SET utf8mb4
   COLLATE utf8mb4_unicode_ci;
   USE novastore_db;
   ```
3. Ve a **`File` → `Open SQL Script...`**, selecciona **`database/novastore.sql`** y haz clic en el rayo (**Execute**).

</details>

<details>
<summary><b>Opción 2: phpMyAdmin (XAMPP)</b></summary>

1. Con MySQL y Apache iniciados en XAMPP, abre `http://localhost/phpmyadmin`.
2. Haz clic en **`Nueva`**, escribe **`novastore_db`**, elige cotejamiento `utf8mb4_unicode_ci` y pulsa **`Crear`**.
3. Selecciona `novastore_db`, ve a la pestaña **`Importar`**, carga **`database/novastore.sql`** y pulsa **`Importar`**.

</details>

<details>
<summary><b>Opción 3: Terminal (CLI)</b></summary>

```bash
mysql -u root -p -e "CREATE DATABASE IF NOT EXISTS novastore_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
mysql -u root -p novastore_db < database/novastore.sql
```
*(Si usas XAMPP sin contraseña en `root`, omite `-p`).*

</details>

3. **Verifica la importación y datos semilla:**
   ```sql
   USE novastore_db;
   SHOW TABLES;
   ```
   Deberás ver las 4 tablas: `usuarios`, `productos`, `pedidos` y `detalle_pedidos`.

   > [!TIP]
   > El script `database/novastore.sql` incluye **6 productos de catálogo**, **3 pedidos de ejemplo** (para alimentar el Dashboard BI) y **usuarios de prueba** (`admin@novastore.com`, `antonella@novastore.com`, `carlos@novastore.com`). Si al iniciar sesión el hash de contraseña de prueba no coincide con tu entorno, registra un usuario desde `POST /api/auth/register` (o el formulario del frontend) y asígnale el rol `ADMIN` con:
   > ```sql
   > UPDATE usuarios SET rol = 'ADMIN' WHERE email = 'admin@novastore.com';
   > ```

### 4. Instalación y Ejecución del Backend
```bash
cd backend
npm install
npm run dev
```
> El servidor API REST quedará corriendo en **`http://localhost:8080`**.

### 5. Instalación y Ejecución del Frontend
En una **nueva terminal** desde la raíz del proyecto:
```bash
cd frontend
npm install
npm run dev
```
> La aplicación web estará disponible en **`http://localhost:5173`**.

---

## 🔐 Variables de Entorno

| Archivo | Variable | Ejemplo / Descripción |
| :--- | :--- | :--- |
| **`backend/.env`** | `PORT` | `8080` |
| **`backend/.env`** | `DB_HOST` | `localhost` |
| **`backend/.env`** | `DB_USER` | `root` |
| **`backend/.env`** | `DB_PASSWORD` | `tu_password_mysql` *(vacío en XAMPP por defecto)* |
| **`backend/.env`** | `DB_NAME` | `novastore_db` |
| **`backend/.env`** | `DB_PORT` | `3306` |
| **`backend/.env`** | `JWT_SECRET` | `tu_clave_secreta_jwt` |
| **`frontend/.env`** | `VITE_API_URL` | `http://localhost:8080/api` |

> [!WARNING]
> Nunca subas archivos `.env` con credenciales reales al repositorio. Asegúrate de que `.env` esté listado en `.gitignore`.

---

## 📡 Endpoints de la API REST

| Método | Endpoint | Acceso | Descripción |
| :---: | :--- | :---: | :--- |
| `POST` | `/api/auth/register` | Público | Registra una nueva cuenta de cliente |
| `POST` | `/api/auth/login` | Público | Autentica al usuario y retorna un token JWT firmado |
| `GET` | `/api/products` | Público | Obtiene todos los productos activos del catálogo |
| `GET` | `/api/products/:id` | Público | Obtiene el detalle de un producto específico |
| `POST` | `/api/products` | `ADMIN` | Crea un nuevo producto en MySQL |
| `PUT` | `/api/products/:id` | `ADMIN` | Actualiza precio, detalles o stock de un producto |
| `DELETE` | `/api/products/:id` | `ADMIN` | Elimina un producto del catálogo |
| `POST` | `/api/orders` | Autenticado | Procesa el checkout, aplica `NOVA10` + IVA 19 % y descuenta stock |
| `GET` | `/api/orders` | `ADMIN` | Obtiene el historial de órdenes y detalles para analítica BI |

---

## 🧪 Aseguramiento de Calidad (QA) — Jest, Supertest y Postman

### Pruebas Automatizadas (Jest + Supertest)
El backend cuenta con **5 suites de pruebas automatizadas y 14 tests aprobados** que validan reglas de dominio, autenticación JWT, CRUD de productos y procesamiento de órdenes.

```bash
cd backend
npm test -- --runInBand --testTimeout=15000
```

### Pruebas Funcionales (Postman)
Colección con **10 escenarios funcionales end-to-end** que validan códigos de estado (`200`, `201`, `400`, `401`, `403`, `404`), contratos JSON, *rollbacks* ante stock insuficiente y encadenamiento dinámico del token JWT:

```javascript
// Script post-respuesta utilizado en POST /api/auth/login
const jsonData = pm.response.json();
if (jsonData.token) {
    pm.environment.set("jwt_token", jsonData.token);
}
```

---

## 🚢 Despliegue en Producción

- **Control de versiones y ramas:** GitHub con `main` (versiones estables), `feature/frontend-ui` (Johanna Camacho) y `feature/backend-hexagonal` (Diego Vallejo).
- **Hosting en producción:** Aplicación desplegada en **Hostinger** con variables de entorno configuradas de forma segura fuera del repositorio.

---

## 👥 Autores y Roles

| Integrante | GitHub | Rol y Responsabilidades |
| :--- | :---: | :--- |
| **Diego Vallejo Llano** | [@dvallejol](https://github.com/dvallejol) | Arquitectura Backend (Hexagonal), Modelado MySQL, Seguridad JWT, Pruebas Automatizadas (Jest/Supertest) y DevOps. |
| **Johanna Andrea Camacho Téllez** | [@j6566910-tech](https://github.com/j6566910-tech) | Desarrollo Frontend SPA (React/Vite), Gestión de Estado (`AuthContext`/`CartContext`), Dashboard BI (`recharts`) y QA (Postman). |

---

<div align="center">
  <sub>Desarrollado con dedicación por <strong>Diego Vallejo Llano</strong> y <strong>Johanna Andrea Camacho Téllez</strong> — CUN, 2026.</sub>
</div>