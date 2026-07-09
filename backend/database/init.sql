-- ============================================
-- Database Schema untuk Dashboard Produk Jatuh
-- ============================================

-- Buat database (jalankan secara terpisah di psql)
-- CREATE DATABASE dashboard_produk_jatuh;

-- Gunakan database
-- \c dashboard_produk_jatuh;

-- Buat tabel waste_log
CREATE TABLE IF NOT EXISTS waste_log (
    id SERIAL PRIMARY KEY,
    tanggal DATE NOT NULL,
    shift VARCHAR(10) NOT NULL CHECK (shift IN ('PAGI', 'MALAM')),
    mesin VARCHAR(20) NOT NULL CHECK (mesin IN ('SPIRAL 1', 'SPIRAL 2', 'ISHIDA', 'AUTONIC')),
    produk VARCHAR(100) NOT NULL,
    kg DECIMAL(10, 2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Buat index untuk performa query
CREATE INDEX IF NOT EXISTS idx_waste_tanggal ON waste_log(tanggal);
CREATE INDEX IF NOT EXISTS idx_waste_shift ON waste_log(shift);
CREATE INDEX IF NOT EXISTS idx_waste_mesin ON waste_log(mesin);
CREATE INDEX IF NOT EXISTS idx_waste_produk ON waste_log(produk);

-- Buat function untuk auto-update updated_at
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ language 'plpgsql';

-- Buat trigger untuk auto-update updated_at
DROP TRIGGER IF EXISTS update_waste_log_updated_at ON waste_log;
CREATE TRIGGER update_waste_log_updated_at
    BEFORE UPDATE ON waste_log
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

-- ============================================
-- Data Awal (Sample Data dari Dashboard)
-- ============================================

INSERT INTO waste_log (tanggal, shift, mesin, produk, kg) VALUES
('2026-06-10', 'PAGI', 'SPIRAL 1', 'BAKSO IKAN', 6.25),
('2026-06-10', 'PAGI', 'SPIRAL 2', 'DUO TWIST', 9.10),
('2026-06-10', 'PAGI', 'ISHIDA', 'CHIKUWA', 19.52),
('2026-06-10', 'PAGI', 'AUTONIC', 'CHIKUWA', 8.15),
('2026-06-10', 'PAGI', 'SPIRAL 1', 'D.BULGOGI', 6.44),
('2026-06-10', 'PAGI', 'SPIRAL 2', 'CUMI', 23.90),
('2026-06-10', 'PAGI', 'SPIRAL 1', 'CUMI', 3.10),
('2026-06-10', 'PAGI', 'SPIRAL 2', 'BAKSO IKAN', 4.46),
('2026-06-10', 'PAGI', 'SPIRAL 1', 'DUO TWIST', 8.70),
('2026-06-10', 'PAGI', 'SPIRAL 2', 'SIOMAY', 1.23),
('2026-06-10', 'PAGI', 'SPIRAL 2', 'D. AYAM', 1.25),
('2026-06-10', 'MALAM', 'SPIRAL 1', 'DUO TWIST', 6.50),
('2026-06-10', 'MALAM', 'SPIRAL 2', 'DUO TWIST', 10.65),
('2026-06-10', 'MALAM', 'ISHIDA', 'CHIKUWA', 9.15),
('2026-06-10', 'MALAM', 'AUTONIC', 'CHIKUWA', 4.40),
('2026-06-10', 'MALAM', 'SPIRAL 1', 'D. AYAM', 3.90),
('2026-06-10', 'MALAM', 'SPIRAL 2', 'D. AYAM', 2.85),
('2026-06-10', 'MALAM', 'AUTONIC', 'D. AYAM', 8.80),
('2026-06-10', 'MALAM', 'SPIRAL 1', 'BAKSO IKAN', 5.29),
('2026-06-10', 'MALAM', 'SPIRAL 2', 'BAKSO IKAN', 6.99),
('2026-06-11', 'PAGI', 'SPIRAL 1', 'FISHROLL', 1.13),
('2026-06-11', 'PAGI', 'ISHIDA', 'CHIKUWA', 6.65),
('2026-06-11', 'PAGI', 'AUTONIC', 'CHIKUWA', 6.00),
('2026-06-11', 'PAGI', 'SPIRAL 1', 'BAKSO UDANG', 5.00),
('2026-06-11', 'PAGI', 'SPIRAL 1', 'SIOMAY', 3.30),
('2026-06-11', 'PAGI', 'SPIRAL 1', 'CUMI', 2.81),
('2026-06-11', 'PAGI', 'SPIRAL 1', 'D. AYAM', 4.62),
('2026-06-11', 'PAGI', 'SPIRAL 1', 'CRAB STICK', 1.49),
('2026-06-11', 'MALAM', 'SPIRAL 1', 'BAKSO UDANG', 5.21),
('2026-06-11', 'MALAM', 'SPIRAL 2', 'D. AYAM', 4.79),
('2026-06-11', 'MALAM', 'ISHIDA', 'CHIKUWA', 11.54),
('2026-06-11', 'MALAM', 'AUTONIC', 'CHIKUWA', 12.70),
('2026-06-11', 'MALAM', 'SPIRAL 1', 'FISHROLL', 0.73),
('2026-06-11', 'MALAM', 'SPIRAL 2', 'NUGGET', 2.10),
('2026-06-11', 'MALAM', 'SPIRAL 1', 'CUMI', 2.98),
('2026-06-11', 'MALAM', 'SPIRAL 1', 'CRAB STICK', 0.34),
('2026-06-11', 'MALAM', 'SPIRAL 1', 'SIOMAY', 0.38),
('2026-06-11', 'MALAM', 'SPIRAL 1', 'D. AYAM', 2.19),
('2026-06-12', 'PAGI', 'SPIRAL 1', 'CUMI', 4.91),
('2026-06-12', 'PAGI', 'SPIRAL 2', 'D. AYAM', 2.22),
('2026-06-12', 'PAGI', 'ISHIDA', 'CHIKUWA', 58.32),
('2026-06-12', 'PAGI', 'AUTONIC', 'CHIKUWA', 7.73),
('2026-06-12', 'PAGI', 'SPIRAL 1', 'D. AYAM', 1.97),
('2026-06-12', 'PAGI', 'SPIRAL 2', 'BAKSO UDANG', 3.55),
('2026-06-12', 'PAGI', 'SPIRAL 1', 'NUGGET', 0.42),
('2026-06-12', 'PAGI', 'SPIRAL 2', 'CUMI', 3.87),
('2026-06-12', 'PAGI', 'SPIRAL 1', 'FISHROLL', 0.62),
('2026-06-12', 'PAGI', 'SPIRAL 2', 'FISHROLL', 2.13),
('2026-06-12', 'PAGI', 'SPIRAL 1', 'OTAK2 12.5', 3.02),
('2026-06-12', 'PAGI', 'SPIRAL 2', 'D. KEJU', 0.72),
('2026-06-12', 'PAGI', 'SPIRAL 1', 'CRAB STICK', 3.72),
('2026-06-12', 'PAGI', 'SPIRAL 2', 'NUGGET', 1.71),
('2026-06-12', 'MALAM', 'SPIRAL 1', 'NUGGET', 0.27),
('2026-06-12', 'MALAM', 'SPIRAL 2', 'D. KEJU', 7.85),
('2026-06-12', 'MALAM', 'ISHIDA', 'CHIKUWA', 11.33),
('2026-06-12', 'MALAM', 'AUTONIC', 'CHIKUWA', 10.46),
('2026-06-12', 'MALAM', 'SPIRAL 1', 'D. KEJU', 6.30),
('2026-06-12', 'MALAM', 'SPIRAL 2', 'CUMI', 12.15),
('2026-06-12', 'MALAM', 'SPIRAL 1', 'CUMI', 3.83),
('2026-06-12', 'MALAM', 'SPIRAL 2', 'CRAB STICK', 1.51),
('2026-06-12', 'MALAM', 'SPIRAL 1', 'OTAK2 12.5', 1.90),
('2026-06-12', 'MALAM', 'SPIRAL 2', 'FISHROLL', 1.95),
('2026-06-12', 'MALAM', 'SPIRAL 1', 'CRAB STICK', 1.59),
('2026-06-12', 'MALAM', 'SPIRAL 2', 'OTAK2 12.5', 0.55),
('2026-06-13', 'PAGI', 'SPIRAL 1', 'SIOMAY', 0.57),
('2026-06-13', 'PAGI', 'SPIRAL 2', 'D. KEJU', 6.69),
('2026-06-13', 'PAGI', 'ISHIDA', 'CHIKUWA', 50.90),
('2026-06-13', 'PAGI', 'AUTONIC', 'CHIKUWA', 12.60),
('2026-06-13', 'PAGI', 'SPIRAL 1', 'OTAK2 12.5', 1.35),
('2026-06-13', 'PAGI', 'SPIRAL 2', 'CUMI', 2.64),
('2026-06-13', 'PAGI', 'SPIRAL 1', 'CUMI', 4.13),
('2026-06-13', 'PAGI', 'SPIRAL 2', 'OTAK2 12.5', 2.61),
('2026-06-13', 'PAGI', 'SPIRAL 1', 'BAKSO IKAN', 2.52),
('2026-06-13', 'PAGI', 'SPIRAL 2', 'FISHROLL', 0.62),
('2026-06-13', 'PAGI', 'SPIRAL 1', 'NUGGET', 0.63),
('2026-06-13', 'PAGI', 'SPIRAL 1', 'D. KEJU', 4.09),
('2026-06-13', 'MALAM', 'SPIRAL 1', 'D. KEJU', 0.80),
('2026-06-13', 'MALAM', 'SPIRAL 2', 'D. BOLOGNESE', 11.21),
('2026-06-13', 'MALAM', 'ISHIDA', 'CHIKUWA', 13.90),
('2026-06-13', 'MALAM', 'AUTONIC', 'CHIKUWA', 6.33),
('2026-06-13', 'MALAM', 'SPIRAL 1', 'FISH TOFU', 7.03),
('2026-06-13', 'MALAM', 'SPIRAL 2', 'FISH TOFU', 0.23),
('2026-06-13', 'MALAM', 'SPIRAL 1', 'CUMI', 2.26),
('2026-06-13', 'MALAM', 'SPIRAL 2', 'BAKSO IKAN', 7.92),
('2026-06-13', 'MALAM', 'SPIRAL 1', 'D. BOLOGNESE', 3.70),
('2026-06-13', 'MALAM', 'SPIRAL 1', 'SIOMAY', 1.38),
('2026-06-13', 'MALAM', 'SPIRAL 1', 'OTAK2 SGP', 0.30),
('2026-06-14', 'PAGI', 'SPIRAL 1', 'FISH TOFU', 2.00),
('2026-06-14', 'PAGI', 'SPIRAL 2', 'OTAK2 12.5', 4.05),
('2026-06-14', 'PAGI', 'ISHIDA', 'CHIKUWA', 18.58),
('2026-06-14', 'PAGI', 'AUTONIC', 'CHIKUWA', 6.18),
('2026-06-14', 'PAGI', 'SPIRAL 1', 'BAKSO IKAN', 8.05),
('2026-06-14', 'PAGI', 'SPIRAL 2', 'FISH TOFU', 1.51),
('2026-06-14', 'PAGI', 'SPIRAL 1', 'SIOMAY', 0.34),
('2026-06-14', 'PAGI', 'SPIRAL 2', 'BAKSO IKAN', 9.14),
('2026-06-14', 'PAGI', 'SPIRAL 1', 'CUMI', 8.37),
('2026-06-14', 'PAGI', 'SPIRAL 2', 'D. BOLOGNESE', 2.94),
('2026-06-14', 'PAGI', 'SPIRAL 1', 'D. SPICY', 1.64),
('2026-06-14', 'PAGI', 'SPIRAL 2', 'FISHROLL', 4.00),
('2026-06-14', 'MALAM', 'SPIRAL 1', 'D. SPICY', 4.20),
('2026-06-14', 'MALAM', 'SPIRAL 2', 'D. SPICY', 9.88),
('2026-06-14', 'MALAM', 'ISHIDA', 'CHIKUWA', 10.52),
('2026-06-14', 'MALAM', 'SPIRAL 1', 'SIOMAY', 2.60),
('2026-06-14', 'MALAM', 'SPIRAL 2', 'SIOMAY', 1.44),
('2026-06-14', 'MALAM', 'SPIRAL 1', 'BAKSO IKAN', 6.70),
('2026-06-14', 'MALAM', 'SPIRAL 2', 'FISHROLL', 3.91),
('2026-06-14', 'MALAM', 'SPIRAL 1', 'FISH TOFU', 1.44),
('2026-06-14', 'MALAM', 'SPIRAL 2', 'CUMI', 2.87),
('2026-06-15', 'PAGI', 'SPIRAL 1', 'CUMI', 2.71),
('2026-06-15', 'PAGI', 'SPIRAL 2', 'CUMI', 4.09),
('2026-06-15', 'PAGI', 'ISHIDA', 'CHIKUWA', 16.79),
('2026-06-15', 'PAGI', 'SPIRAL 1', 'D. SPICY', 0.78),
('2026-06-15', 'PAGI', 'SPIRAL 2', 'D. SPICY', 1.49),
('2026-06-15', 'PAGI', 'SPIRAL 1', 'BAKSO IKAN', 2.76),
('2026-06-15', 'PAGI', 'SPIRAL 1', 'FISH TOFU', 3.68),
('2026-06-15', 'MALAM', 'SPIRAL 1', 'FISH TOFU', 8.57),
('2026-06-15', 'MALAM', 'SPIRAL 2', 'FISH TOFU', 2.82),
('2026-06-15', 'MALAM', 'ISHIDA', 'CHIKUWA', 16.41),
('2026-06-15', 'MALAM', 'SPIRAL 1', 'FISHROLL', 6.67),
('2026-06-15', 'MALAM', 'SPIRAL 2', 'CUMI', 1.45),
('2026-06-15', 'MALAM', 'SPIRAL 1', 'OTAK2 12.5', 3.07),
('2026-06-15', 'MALAM', 'SPIRAL 2', 'OTAK2 12.5', 2.61),
('2026-06-15', 'MALAM', 'SPIRAL 1', 'SIOMAY', 1.07),
('2026-06-15', 'MALAM', 'SPIRAL 2', 'D. SPICY', 2.15);

-- Verifikasi data
SELECT 
    COUNT(*) as total_records,
    SUM(kg) as total_kg,
    MIN(tanggal) as tanggal_awal,
    MAX(tanggal) as tanggal_akhir
FROM waste_log;
