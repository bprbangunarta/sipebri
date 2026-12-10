# Docker SIPEBRI

| Nama | Isi |
|---|---|
| `stg-sipebri-app` | PHP-FPM 8.3 + pdo_mysql, sqlsrv/pdo_sqlsrv (ODBC 18), gd, imagick, zip, intl, bcmath |
| `stg-sipebri-nginx` | Nginx, menyajikan `public/` (aset Vite sudah di-build di image) |
| `stg-sipebri-db` | MySQL 8.4 (opsional, profile `db`) |
| `sipebri-storage` | volume `storage/` (upload, QR, log, session) |
| `sipebri-db-data` | volume data MySQL |
| `sipebri-net` | network |

## Variabel tambahan di `.env`

```
SIPEBRI_HTTP_PORT=8810          # port web di host
SIPEBRI_HTTP_BIND=0.0.0.0       # 127.0.0.1 bila di belakang reverse proxy (aaPanel)
SIPEBRI_DB_HOST=                # kosong = pakai DB_HOST .env; isi stg-sipebri-db bila --profile db
SIPEBRI_DB_PORT=                # kosong = pakai DB_PORT .env
SIPEBRI_DB_FORWARD_PORT=33060   # port MySQL container di host (profile db)
SIPEBRI_DB_ROOT_PASSWORD=...
```

`DB_DATABASE`, `DB_USERNAME`, `DB_PASSWORD`, dan koneksi SQL Server (`DB_*_2`)
tetap dibaca dari `.env`. Hindari karakter `$` di password, karena compose
menganggapnya variabel.

## Menjalankan

Dengan MySQL di container:

```
docker compose --profile db up -d --build
```

Dengan MySQL di luar container (set `SIPEBRI_DB_HOST` dulu):

```
docker compose up -d --build
```

Impor struktur/data awal: taruh file `.sql` di `docker/mysql/init/` sebelum
volume `sipebri-db-data` pertama kali dibuat.

## Perintah berguna

```
docker compose exec stg-sipebri-app php artisan migrate:status
docker compose logs -f stg-sipebri-app
docker compose down            # volume tetap aman
```

Bila `APP_ENV=production`, entrypoint menjalankan `config:cache` dan
`view:cache`. Setelah mengubah `.env`, jalankan `docker compose up -d` agar
container dibuat ulang.
