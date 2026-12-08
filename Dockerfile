FROM php:8.3-cli
RUN apt-get update && apt-get install -y git unzip libpq-dev && docker-php-ext-install pdo_pgsql
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer
WORKDIR /app
COPY . .
RUN mv resources/views/Mahasiswa resources/views/mahasiswa
RUN sed -i '/withMiddleware/a $middleware->trustProxies(at: "*");' bootstrap/app.php
RUN composer install --no-dev --optimize-autoloader --no-interaction
CMD php artisan migrate --force && php artisan serve --host=0.0.0.0 --port=${PORT:-10000}
