#!/bin/bash

echo "============================================"
echo "Setup Database Dashboard Produk Jatuh"
echo "============================================"
echo ""

read -p "Masukkan username PostgreSQL (default: postgres): " DB_USER
DB_USER=${DB_USER:-postgres}

read -p "Masukkan nama database (default: dashboard_produk_jatuh): " DB_NAME
DB_NAME=${DB_NAME:-dashboard_produk_jatuh}

echo ""
echo "Membuat database $DB_NAME..."
psql -U $DB_USER -c "CREATE DATABASE $DB_NAME;" 2>/dev/null

echo "Mengimport schema dan data..."
psql -U $DB_USER -d $DB_NAME -f database/init.sql

echo ""
echo "============================================"
echo "Setup selesai!"
echo "Database: $DB_NAME"
echo "============================================"
