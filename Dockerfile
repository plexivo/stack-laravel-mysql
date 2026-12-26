FROM composer:2 AS vendor
WORKDIR /app
COPY composer.json composer.lock ./
RUN composer install --no-dev --no-scripts --no-autoloader --prefer-dist --no-interaction
COPY . .
RUN composer dump-autoload --optimize --no-dev --no-scripts

FROM php:8.4-apache
RUN docker-php-ext-install pdo_mysql opcache \
 && a2enmod rewrite \
 && rm -f /etc/apache2/ports.conf /etc/apache2/sites-enabled/* /etc/apache2/mods-enabled/mpm_*.conf \
 && sed -i '/ports.conf/d' /etc/apache2/apache2.conf \
 && echo 'ServerName localhost' >> /etc/apache2/apache2.conf \
 && mv "$PHP_INI_DIR/php.ini-production" "$PHP_INI_DIR/php.ini"
COPY docker/apache.conf /etc/apache2/sites-enabled/app.conf
ENV PORT=8080 APP_ENV=production APP_DEBUG=false LOG_CHANNEL=stderr SESSION_DRIVER=cookie CACHE_STORE=file QUEUE_CONNECTION=sync DB_CONNECTION=mysql
WORKDIR /app
COPY --from=vendor /app /app
RUN mkdir -p storage/framework/cache/data storage/framework/sessions storage/framework/views storage/logs bootstrap/cache \
 && chown -R www-data:www-data storage bootstrap/cache /var/run/apache2 /var/lock/apache2 /var/log/apache2
USER www-data
EXPOSE 8080
CMD ["sh", "docker/start.sh"]
