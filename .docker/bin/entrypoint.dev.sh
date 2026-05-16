#!/bin/bash

set -e

cd /var/www

if [ ! -d "vendor" ] && [ -f "composer.json" ]; then
    composer install
fi

if [ ! -f ".env" ] && [ -f ".env.example" ]; then
    cp .env.example .env
fi

if [ -f "artisan" ]; then
    php artisan key:generate --force
    php artisan migrate --force
fi

exec "$@"