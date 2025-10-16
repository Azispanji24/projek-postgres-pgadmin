---
## 🧭 Deskripsi Projek
Projek ini bertujuan untuk membuat environment database dengan Docker, mengatur variabel lingkungan menggunakan file `.env`, serta membuat schema dan role database melalui file SQL.
---

## ⚙️ Persiapan

### 1. Buat file `.env`

Isi file `.env` sesuai dengan konfigurasi yang akan digunakan:

```env

# === PostgreSQL Configuration ===
POSTGRES_USER=your_postgres_username
POSTGRES_PASSWORD=your_postgres_password

# === pgAdmin Configuration ===
PGADMIN_EMAIL=admin@example.com
PGADMIN_PASSWORD=your_pgadmin_password


Pastikan Docker sudah terinstall dan berjalan.
Jalankan perintah berikut di terminal:

    docker-compose up -d

Cek container yang berjalan:

    docker ps

Masuk ke dalam container database:

    docker exec -it nama_container psql -U admin -d projek_1


###Inisialisasi Database
1. Jalankan create_schema.sql

File ini berisi perintah untuk membuat tabel di database.

    isi dari file create_schema.sql

Cara menjalankan:

docker exec -i nama_container psql -U admin -d projek_1 < create_schema.sql


2. Jalankan create_roles.sql

File ini berisi perintah untuk membuat role/akses ke database.

    isi dari create_roles.sql

Cara menjalankan:

docker exec -i nama_container psql -U admin -d projek_1 < create_roles.sql


File .gitignore digunakan untuk mencegah file .env ikut di-push ke GitHub:

# Ignore environment files
.env


###Catatan Tambahan

docker-compose.yml digunakan untuk menjalankan database Postgres dengan mudah.

create_schema.sql dan create_roles.sql hanya dijalankan sekali saat setup awal.

File .env.example digunakan sebagai template untuk orang lain yang ingin menjalankan project ini.



🧹 Perintah Tambahan

Stop container:

    docker-compose down


Lihat log:

    docker-compose logs


👨‍💻 Author

Azis Panji Gumilang — Mahasiswa IT 2023 UIN Sunan Gunung Djati Bandung

📅 2025
```
