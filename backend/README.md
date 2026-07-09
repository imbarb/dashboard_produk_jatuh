# Dashboard Produk Jatuh - Backend API

Backend API untuk Dashboard Analisis Produk Jatuh (Waste Tracker) menggunakan Node.js dan PostgreSQL.

## Prerequisites

1. Node.js (v14 atau lebih tinggi)
2. PostgreSQL (v12 atau lebih tinggi)
3. npm atau yarn

## Instalasi

### 1. Clone/Download Project

```bash
cd backend
```

### 2. Install Dependencies

```bash
npm install
```

### 3. Konfigurasi Database

Edit file `.env` dan sesuaikan dengan konfigurasi PostgreSQL Anda:

```env
DB_HOST=localhost
DB_PORT=5432
DB_USER=postgres
DB_PASSWORD=your_password
DB_NAME=dashboard_produk_jatuh
PORT=3000
```

### 4. Setup Database PostgreSQL

Buka terminal dan jalankan:

```bash
# Login ke PostgreSQL
psql -U postgres

# Buat database
CREATE DATABASE dashboard_produk_jatuh;

# Keluar dari psql
\q

# Import schema dan data awal
psql -U postgres -d dashboard_produk_jatuh -f database/init.sql
```

Atau gunakan pgAdmin atau DBeaver untuk menjalankan script `database/init.sql`.

### 5. Jalankan Server

```bash
# Development mode (dengan auto-reload)
npm run dev

# Production mode
npm start
```

Server akan berjalan di `http://localhost:3000`

## API Endpoints

### Health Check
```
GET /api/health
```

### Data Operations

#### Get All Data (dengan filter opsional)
```
GET /api/waste?tanggal=2026-06-10&shift=PAGI&mesin=ISHIDA&produk=CHIKUWA
```

#### Get Filter Options
```
GET /api/waste/filters
```

#### Get KPI Summary
```
GET /api/waste/kpi?tanggal=ALL&shift=ALL&mesin=ALL&produk=ALL
```

#### Get Trend Chart Data
```
GET /api/waste/chart/trend
```

#### Get Machine Distribution Chart Data
```
GET /api/waste/chart/machine
```

#### Get Top Products Chart Data
```
GET /api/waste/chart/product?limit=5
```

#### Add New Data
```
POST /api/waste
Content-Type: application/json

{
  "tanggal": "2026-06-16",
  "shift": "PAGI",
  "mesin": "SPIRAL 1",
  "produk": "CHIKUWA",
  "kg": 5.5
}
```

#### Bulk Import Data
```
POST /api/waste/bulk
Content-Type: application/json

{
  "data": [
    {"Tanggal": "2026-06-16", "Shift": "PAGI", "Mesin": "SPIRAL 1", "Produk": "CHIKUWA", "KG": 5.5},
    {"Tanggal": "2026-06-16", "Shift": "MALAM", "Mesin": "ISHIDA", "Produk": "CHIKUWA", "KG": 10.2}
  ]
}
```

#### Update Data
```
PUT /api/waste/:id
Content-Type: application/json

{
  "tanggal": "2026-06-16",
  "shift": "MALAM",
  "mesin": "SPIRAL 1",
  "produk": "CHIKUWA",
  "kg": 7.5
}
```

#### Delete Data
```
DELETE /api/waste/:id
```

## Database Schema

```sql
CREATE TABLE waste_log (
    id SERIAL PRIMARY KEY,
    tanggal DATE NOT NULL,
    shift VARCHAR(10) NOT NULL CHECK (shift IN ('PAGI', 'MALAM')),
    mesin VARCHAR(20) NOT NULL CHECK (mesin IN ('SPIRAL 1', 'SPIRAL 2', 'ISHIDA', 'AUTONIC')),
    produk VARCHAR(100) NOT NULL,
    kg DECIMAL(10, 2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

## Testing API

Gunakan Postman, Insomnia, atau curl untuk testing API.

Contoh curl:

```bash
# Health check
curl http://localhost:3000/api/health

# Get all data
curl http://localhost:3000/api/waste

# Get KPI
curl http://localhost:3000/api/waste/kpi

# Add new data
curl -X POST http://localhost:3000/api/waste \
  -H "Content-Type: application/json" \
  -d '{"tanggal":"2026-06-16","shift":"PAGI","mesin":"SPIRAL 1","produk":"TEST PRODUCT","kg":10.5}'
```

## License

MIT
