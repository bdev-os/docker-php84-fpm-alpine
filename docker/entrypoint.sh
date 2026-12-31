#!/usr/bin/env sh
set -eu

if [ "$#" -eq 0 ]; then
    exec php-fpm -F
fi

if [ "${1#-}" != "$1" ]; then
    exec php-fpm "$@"
fi

exec "$@"
