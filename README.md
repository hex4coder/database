# Database Stack (PostgreSQL + MariaDB + DBeaver)

Docker Compose stack untuk pengembangan lokal. Semua data disimpan di folder host sehingga tetap ada saat container di-restart/dihapus.

## Struktur folder

```
~/projects/database/
├── docker-compose.yml
├── .env.example      -> salin ke .env sebelum menjalankan (cp .env.example .env)
├── .gitignore
├── README.md
├── postgres/data/   -> data PostgreSQL (/var/lib/postgresql/data)
├── mariadb/data/    -> data MariaDB (/var/lib/mysql)
└── dbeaver/
    ├── data/        -> workspace CloudBeaver (/opt/cloudbeaver/workspace)
    └── initial-data-sources.conf  -> koneksi awal yang otomatis dibuat
```

## Akses

| Layanan | URL / Host | Port | User | Password | Database |
|---|---|---|---|---|---|
| DBeaver (CloudBeaver, web UI) | http://localhost:8978 | 8978 | (login admin opsional) | - | - |
| PostgreSQL | localhost / `postgres` (dalam jaringan `dbnet`) | 5432 | `postgres` | `postgres` | `postgres_db` |
| MariaDB | localhost / `mariadb` (dalam jaringan `dbnet`) | 3306 | `dbuser` | `dbpass` | `mariadb_db` |
| MariaDB root | localhost | 3306 | `root` | `rootpass` | - |

Koneksi **PostgreSQL (Local)** dan **MariaDB (Local)** sudah ditambahkan otomatis di DBeaver saat pertama kali dijalankan (file `dbeaver/initial-data-sources.conf` disalin ke workspace saat startup). Jika belum muncul, tambahkan manual dengan host `postgres` / `mariadb` (bukan `localhost`) karena container berada di network yang sama.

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
