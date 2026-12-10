# syntax=docker/dockerfile:1
# Image SIPEBRI: sipebri-app (PHP-FPM) dan sipebri-nginx (web server).

# ---------------------------------------------------------------
# Tahap 1: build aset Vite (public/build)
# ---------------------------------------------------------------
FROM node:20-alpine AS sipebri-assets
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci --no-audit --no-fund
COPY vite.config.js tailwind.config.js postcss.config.js ./
COPY resources ./resources
RUN npm run build

# ---------------------------------------------------------------
# Tahap 2: PHP-FPM 8.3 + ekstensi (mysql, sqlsrv, gd, imagick, zip)
# ---------------------------------------------------------------
FROM php:8.3-fpm-bookworm AS sipebri-app

ARG SQLSRV_VERSION=5.12.0
ENV TZ=Asia/Jakarta \
    ACCEPT_EULA=Y \
    COMPOSER_ALLOW_SUPERUSER=1

RUN set -eux; \
    apt-get update; \
    apt-get install -y --no-install-recommends \
        curl gnupg ca-certificates unzip git tzdata \
        libpng-dev libjpeg62-turbo-dev libfreetype6-dev libwebp-dev \
        libzip-dev libicu-dev libxml2-dev libonig-dev \
        libmagickwand-dev unixodbc-dev; \
    # Driver ODBC 18 Microsoft untuk SQL Server
    curl -fsSL https://packages.microsoft.com/keys/microsoft.asc \
        | gpg --dearmor -o /usr/share/keyrings/microsoft-prod.gpg; \
    echo "deb [arch=amd64 signed-by=/usr/share/keyrings/microsoft-prod.gpg] https://packages.microsoft.com/debian/12/prod bookworm main" \
        > /etc/apt/sources.list.d/mssql-release.list; \
    apt-get update; \
    apt-get install -y --no-install-recommends msodbcsql18; \
    # Ekstensi bawaan PHP
    docker-php-ext-configure gd --with-freetype --with-jpeg --with-webp; \
    docker-php-ext-install -j"$(nproc)" pdo_mysql mysqli gd zip intl bcmath exif opcache; \
    # Ekstensi PECL
    pecl install imagick sqlsrv-${SQLSRV_VERSION} pdo_sqlsrv-${SQLSRV_VERSION}; \
    docker-php-ext-enable imagick sqlsrv pdo_sqlsrv; \
    rm -rf /tmp/pear /var/lib/apt/lists/*

COPY --from=composer:2 /usr/bin/composer /usr/bin/composer
COPY docker/php/sipebri.ini /usr/local/etc/php/conf.d/zz-sipebri.ini
COPY docker/php/sipebri-fpm.conf /usr/local/etc/php-fpm.d/zz-sipebri.conf

WORKDIR /var/www/html

# Dependensi composer dulu supaya layer cache terpakai
COPY composer.json composer.lock ./
RUN composer install --no-dev --no-scripts --no-autoloader --no-interaction --prefer-dist

COPY . .
COPY --from=sipebri-assets /app/public/build ./public/build

RUN set -eux; \
    composer dump-autoload --optimize --no-dev; \
    mkdir -p storage/app/public storage/framework/cache storage/framework/sessions \
             storage/framework/views storage/logs bootstrap/cache; \
    rm -rf public/storage; \
    ln -s ../storage/app/public public/storage; \
    chown -R www-data:www-data storage bootstrap/cache

COPY docker/php/sipebri-entrypoint.sh /usr/local/bin/sipebri-entrypoint
# Buang CRLF bila file tersimpan dari Windows
RUN sed -i "s/\r$//" /usr/local/bin/sipebri-entrypoint \
    && chmod +x /usr/local/bin/sipebri-entrypoint

ENTRYPOINT ["sipebri-entrypoint"]
CMD ["php-fpm"]

# ---------------------------------------------------------------
# Tahap 3: Nginx dengan isi folder public yang sama
# ---------------------------------------------------------------
FROM nginx:1.27-alpine AS sipebri-nginx
ENV TZ=Asia/Jakarta
COPY docker/nginx/sipebri.conf /etc/nginx/conf.d/default.conf
COPY --from=sipebri-app /var/www/html/public /var/www/html/public
