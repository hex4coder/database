-- Database aplikasi tambahan (dibuat otomatis saat inisialisasi pertama)
CREATE DATABASE IF NOT EXISTS app_db;
GRANT ALL PRIVILEGES ON app_db.* TO 'dbuser'@'%';
FLUSH PRIVILEGES;
