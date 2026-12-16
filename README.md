# 🛒 NovaStore Hexagonal — Full-Stack E-Commerce Platform

![Node.js](https://img.shields.io/badge/Node.js-18%2B-339933?style=flat&logo=nodedotjs&logoColor=white)
![Express](https://img.shields.io/badge/Express-4.x-000000?style=flat&logo=express&logoColor=white)
![React](https://img.shields.io/badge/React-18-61DAFB?style=flat&logo=react&logoColor=black)
![Vite](https://img.shields.io/badge/Vite-5.x-646CFF?style=flat&logo=vite&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1?style=flat&logo=mysql&logoColor=white)
![Architecture](https://img.shields.io/badge/Architecture-Hexagonal%20(Ports%20%26%20Adapters)-blueviolet)

**NovaStore Hexagonal** is a modern Full-Stack e-commerce web application built with **React + Vite**, **Node.js + Express**, and **MySQL**. The backend strictly implements the **Hexagonal Architecture (Ports & Adapters)** pattern to decouple core business rules from external frameworks, database engines, and simulated payment gateways.

Developed as an academic engineering project for the **Web Development** course at **Corporación Unificada Nacional de Educación Superior (CUN)** — Group `54497`.

---

## 📋 Table of Contents

- [Key Features](#-key-features)
- [System Architecture](#-system-architecture)
- [Project Structure](#-project-structure)
- [Tech Stack](#-tech-stack)
- [Getting Started & Installation](#-getting-started--installation)
- [Environment Variables](#-environment-variables)
- [API REST Endpoints](#-api-rest-endpoints)
- [Quality Assurance (QA) with Postman](#-quality-assurance-qa-with-postman)
- [Authors & Roles](#-authors--roles)

---

## ✨ Key Features

- **Hexagonal Backend Architecture:** Strict separation between `domain`, `application` (use cases & ports), and `infrastructure` (Express controllers & MySQL repositories).
- **JWT Authentication & Role-Based Access Control:** Stateless session management with password hashing (`bcryptjs`) and role differentiation (`ADMIN` vs. `CLIENTE`).
- **Interactive Storefront & Dynamic Cart:** Real-time product search, category filtering, automatic promotional coupon validation (`NOVA10` for 10% off), and dynamic VAT (`IVA 19%`) calculation.
- **NovaPay Gateway Sandbox:** Simulated payment checkout supporting **Nequi**, **PSE**, and **Credit/Debit Card** flows.
- **Automated WhatsApp Receipt:** Generates a pre-formatted `wa.me` link containing the order summary, payment method, and itemized breakdown upon successful checkout.
- **Admin Business Intelligence (BI) Dashboard:** Protected administrative view powered by `recharts` displaying KPIs and monthly sales evolution charts (February – December 2026), alongside full product CRUD management.

---

## 🏗️ System Architecture

```text
+-----------------------------------------------------------------------------------+
|                        CLIENT LAYER - FRONTEND SPA (React + Vite)                 |
|  [Pages: Catalog, Cart, ProductDetail, Login, AdminBI]  --> [Auth & Cart Context] |
|                        |                                                          |
|              [Centralized HTTP Client: src/services/api.js]                       |
+------------------------|----------------------------------------------------------+
                         |  HTTP / JSON (REST API + Bearer JWT)
                         v
+-----------------------------------------------------------------------------------+
|                    SERVER LAYER - HEXAGONAL BACKEND (Node + Express)              |
|                                                                                   |
|  [Infrastructure - Driving Adapters]: Express Routes, Controllers & Auth Middleware |
|                                         |                                         |
|                                         v                                         |
|  [Application Layer]: Use Cases (CreateOrder, ManageProducts, AuthUser) & Ports   |
|                                         |                                         |
|                                         v                                         |
|  [Domain Layer]: Pure Business Entities (Product, Order, User) & Tax/Coupon Rules |
|                                         |                                         |
|                                         v                                         |
|  [Infrastructure - Driven Adapters]: MySQL Repositories (mysql2) & NovaPay Adapter|
+-----------------------------------------|-----------------------------------------+
                                          | SQL Queries (TCP/IP)
                                          v
                        +-----------------------------------+
                        |     PERSISTENCE LAYER (MySQL)     |
                        |  usuarios | productos | pedidos   |
                        |         | detalle_pedidos         |
                        +-----------------------------------+
```

---

## 📁 Project Structure

```text
novastore-hexagonal/
├── backend/                          # Node.js + Express REST API
│   ├── src/
│   │   ├── domain/                   # Core business entities & domain rules
│   │   ├── application/              # Use cases & repository port interfaces
│   │   └── infrastructure/           # HTTP controllers, middlewares & MySQL adapters
│   ├── .env.example                  # Backend environment template
│   ├── package.json
│   └── server.js                     # Application entry point (Port 8080)
│
├── database/                         # Relational database scripts
│   └── novastore.sql                 # DDL schema (tables, PK/FK) & initial seed data
│
└── frontend/                         # React + Vite Single Page Application
    ├── src/
    │   ├── assets/                   # Static assets & images
    │   ├── components/               # Reusable UI components & NovaPay Sandbox modal
    │   ├── context/                  # Global state (AuthContext.jsx, CartContext.jsx)
    │   ├── pages/                    # Application views (Admin, Cart, Catalog, Login)
    │   ├── services/                 # Centralized fetch wrapper (api.js)
    │   ├── App.css
    │   └── App.jsx
    ├── .env.example                  # Frontend environment template
    └── package.json
```

---

## 🛠️ Tech Stack

| Layer | Technologies & Libraries |
| :--- | :--- |
| **Frontend** | React 18, Vite, React Router DOM, React Context API, `recharts` (BI Charts), CSS3 |
| **Backend** | Node.js, Express, `jsonwebtoken` (JWT), `bcryptjs`, `cors`, `dotenv` |
| **Database** | MySQL 8.0, `mysql2` (Promise pool & prepared statements) |
| **QA & DevOps** | Postman (Automated test assertions), Git, GitHub |

---

## 🚀 Getting Started & Installation

### Prerequisites
- **Node.js** (`v18.x` or higher) & `npm`
- **MySQL Server** (`v8.0` or XAMPP/MySQL Workbench)

### 1. Clone the Repository
```bash
git clone https://github.com/dvallejo/novastore-hexagonal.git
cd novastore-hexagonal
```

### 2. Database Setup (MySQL)
1. Open **MySQL Workbench** or **phpMyAdmin**.
2. Create a new database named `novastore_db` (or the name defined in your `.env`).
3. Import and execute the SQL script located at `database/novastore.sql` to generate the `usuarios`, `productos`, `pedidos`, and `detalle_pedidos` tables along with initial seed records.

### 3. Backend Setup
```bash
cd backend
npm install
# Create a .env file based on the configuration below
npm run dev
```
The API server will start at `http://localhost:8080`.

### 4. Frontend Setup
```bash
cd ../frontend
npm install
# Create a .env file with VITE_API_URL=http://localhost:8080/api
npm run dev
```
The client application will be available at `http://localhost:5173`.

---

## 🔐 Environment Variables

### Backend (`backend/.env`)
```env
PORT=8080
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=your_mysql_password
DB_NAME=novastore_db
DB_PORT=3306
JWT_SECRET=your_super_secret_jwt_key
```

### Frontend (`frontend/.env`)
```env
VITE_API_URL=http://localhost:8080/api
```

---

## 📡 API REST Endpoints

| Method | Endpoint | Access | Description |
| :--- | :--- | :--- | :--- |
| `POST` | `/api/auth/register` | Public | Register a new customer account |
| `POST` | `/api/auth/login` | Public | Authenticate user and return signed JWT |
| `GET` | `/api/products` | Public | Retrieve all active catalog products |
| `GET` | `/api/products/:id` | Public | Get detailed information for a single product |
| `POST` | `/api/products` | `ADMIN` | Create a new product in MySQL |
| `PUT` | `/api/products/:id` | `ADMIN` | Update product price, details, or stock |
| `DELETE` | `/api/products/:id` | `ADMIN` | Remove a product from the catalog |
| `POST` | `/api/orders` | Authenticated | Process checkout, apply `NOVA10` + 19% VAT, and deduct stock |
| `GET` | `/api/orders` | `ADMIN` | Retrieve order history and line items for BI analytics |

---

## 🧪 Quality Assurance (QA) with Postman

The project includes an automated test suite in **Postman** validating status codes (`200`, `201`, `400`, `401`, `404`), JSON response contracts, SQL transaction rollbacks on insufficient stock, and dynamic JWT token chaining:

```javascript
// Post-response script used in POST /api/auth/login
const jsonData = pm.response.json();
if (jsonData.token) {
    pm.environment.set("jwt_token", jsonData.token);
}
```

---

## 👥 Authors & Roles

- **Diego Vallejo Llano** — *Backend Architecture (Hexagonal), MySQL Database Modeling, JWT Security & DevOps*
- **Johanna Andrea Camacho Téllez** — *Frontend SPA Development (React/Vite), State Management, BI Dashboard (`recharts`) & QA Testing*