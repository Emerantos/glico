#!/bin/bash

set -e

cd /var/www

if [ -d "/var/www/public_built_assets" ]; then
    rm -rf /var/www/public/build
    cp -r /var/www/public_built_assets /var/www/public/build
fi

php artisan config:cache
php artisan route:cache
php artisan view:cache

exec "$@"