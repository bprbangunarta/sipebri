#!/bin/sh
set -e
cd /var/www/html

# Folder storage bisa berasal dari volume kosong: pastikan strukturnya ada
mkdir -p storage/app/public storage/framework/cache/data storage/framework/sessions \
         storage/framework/views storage/logs bootstrap/cache
chown -R www-data:www-data storage bootstrap/cache

if [ "$APP_ENV" = "production" ]; then
    php artisan config:cache
    php artisan view:cache
else
    php artisan config:clear >/dev/null 2>&1 || true
fi

exec "$@"
