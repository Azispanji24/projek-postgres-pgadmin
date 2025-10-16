-- ============================
-- CREATE SCHEMA DAN TABEL
-- ============================

-- Buat schema SALAM (jika belum ada)
CREATE SCHEMA IF NOT EXISTS SALAM;

-- Buat tabel mahasiswas dalam schema SALAM
CREATE TABLE IF NOT EXISTS SALAM.mahasiswas (
    nim VARCHAR(10) PRIMARY KEY,
    nama VARCHAR(50) UNIQUE,
    umur INT CHECK (umur >= 17 AND umur <= 40),
    email VARCHAR(100) UNIQUE
);

-- (Opsional) Tambahkan contoh data awal
INSERT INTO SALAM.mahasiswas (nim, nama, umur, email) VALUES
('001', 'Panjo', 20, 'panjo@example.com')
ON CONFLICT DO NOTHING;
