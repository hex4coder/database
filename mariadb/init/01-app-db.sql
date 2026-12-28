-- Database aplikasi tambahan & hak akses dev (dibuat otomatis saat inisialisasi pertama)
CREATE DATABASE IF NOT EXISTS app_db;
GRANT ALL PRIVILEGES ON *.* TO 'dbuser'@'%';
FLUSH PRIVILEGES;
