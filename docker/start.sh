#!/bin/sh
# Plexivo gives MYSQL_URL and the database's own certificate, MYSQL_CA_CERT.
if [ -n "$MYSQL_URL" ]; then export DB_URL="${MYSQL_URL%%\?*}"; fi
if [ -n "$MYSQL_CA_CERT" ]; then
  printf '%s\n' "$MYSQL_CA_CERT" > /tmp/mysql-ca.pem
  export MYSQL_ATTR_SSL_CA=/tmp/mysql-ca.pem
fi
# Set APP_KEY in Plexivo Secrets for your own. Until then it is made from the database's
# secret address, so it stays the same when the app starts again.
if [ -z "$APP_KEY" ]; then
  APP_KEY="base64:$(printf '%s' "app-key:${MYSQL_URL:-$(head -c 32 /dev/urandom | base64)}" | openssl dgst -sha256 -binary | base64)"
  export APP_KEY
fi
php artisan config:cache >/dev/null
# The tables are made as soon as the database answers; the app serves meanwhile.
(until php artisan migrate --force; do sleep 5; done) &
exec apache2-foreground
