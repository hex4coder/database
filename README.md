# Database Stack (PostgreSQL + MariaDB + DBeaver)

Docker Compose stack untuk pengembangan lokal. Semua data disimpan di folder host sehingga tetap ada saat container di-restart/dihapus.

## Struktur folder

```
~/projects/database/
├── docker-compose.yml
├── .env.example          -> salin ke .env sebelum menjalankan (cp .env.example .env)
├── .gitignore
├── README.md
├── postgres/
│   ├── data/             -> data PostgreSQL (/var/lib/postgresql/data)
│   └── init/             -> SQL inisialisasi (dijalankan saat data kosong pertama kali)
├── mariadb/
│   ├── data/             -> data MariaDB (/var/lib/mysql)
│   └── init/             -> SQL inisialisasi (dijalankan saat data kosong pertama kali)
└── dbeaver/
    ├── data/             -> workspace CloudBeaver (/opt/cloudbeaver/workspace)
    ├── initial-data.conf -> admin awal CloudBeaver (cbadmin / Cbadmin1)
    └── initial-data-sources.conf -> koneksi awal PostgreSQL & MariaDB
```

## Akses

| Layanan | URL / Host | Port | User | Password | Database |
|---|---|---|---|---|---|
| DBeaver (CloudBeaver, web UI) | http://localhost:8978 | 8978 | `cbadmin` | `Cbadmin1` | - |
| PostgreSQL | localhost / `postgres` (dalam jaringan `dbnet`) | 5432 | `postgres` | `postgres` | `postgres_db` |
| MariaDB | localhost / `mariadb` (dalam jaringan `dbnet`) | 3306 | `dbuser` | `dbpass` | `mariadb_db` (hak penuh `ALL ON *.*` untuk development, bisa `CREATE DATABASE` bebas) |
| MariaDB root | localhost | 3306 | `root` | `rootpass` | - |

Koneksi **PostgreSQL (Local)** dan **MariaDB (Local)** sudah ditambahkan otomatis di DBeaver saat pertama kali dijalankan (file `dbeaver/initial-data-sources.conf` disalin ke workspace saat startup) dan sudah terverifikasi bisa mengeksekusi query. Jika workspace dihapus sampai kosong, selesaikan wizard setup pertama di browser (atau panggil `query { configureServer(configuration: { serverName: "DBeaver Local", adminName: "cbadmin", adminPassword: "Cbadmin1", anonymousAccessEnabled: true }) }` pada `/api/gql`).

Jika ingin menambah koneksi manual, gunakan host `postgres` / `mariadb` (bukan `localhost`) karena container berada di network yang sama.

## Database tambahan

Selain database bawaan (`postgres_db` dan `mariadb_db`), tersedia juga **`app_db`** di PostgreSQL dan MariaDB. Skrip di `postgres/init/01-app-db.sql` dan `mariadb/init/01-app-db.sql` berjalan otomatis saat inisialisasi pertama (jika folder data kosong); `dbuser` juga diberi akses penuh ke `app_db` di MariaDB.

Untuk membuat database baru lain setelah stack berjalan, bisa lewat SQL editor di DBeaver, misalnya:

```sql
-- PostgreSQL
CREATE DATABASE nama_database;

-- MariaDB (dbuser sudah punya hak global, tidak perlu GRANT manual)
CREATE DATABASE nama_database;
```

> Catatan: DBeaver Desktop tidak menyediakan image Docker resmi; yang dipakai di sini adalah **CloudBeaver** (versi web resmi dari DBeaver) yang berfungsi sebagai GUI manajemen database.

## Perintah

```bash
cd ~/projects/database
docker compose up -d          # jalankan semua layanan
docker compose ps             # cek status & health
docker compose logs -f        # lihat log
docker compose down           # hentikan (data tetap tersimpan)
```

Jika user `kaco` belum masuk grup `docker` pada sesi terminal saat ini, jalankan `newgrp docker` atau gunakan `sg docker -c 'docker compose ...'`.

## Contoh koneksi CLI

```bash
docker compose exec postgres psql -U postgres -d postgres_db
docker compose exec mariadb mariadb -u dbuser -pdbpass mariadb_db
```
