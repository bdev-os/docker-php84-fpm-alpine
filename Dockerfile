FROM php:8.4-fpm-alpine

LABEL org.opencontainers.image.title="PHP 8.4 FPM Alpine Base" \
      org.opencontainers.image.description="Base PHP 8.4-FPM Alpine image with Composer 2 and OPcache" \
      org.opencontainers.image.vendor="BRACODEV" \
      org.opencontainers.image.source="https://github.com/bracodev/php84-fpm-alpine"

RUN apk add --no-cache \
    git \
    curl \
    fcgi \
    zip \
    unzip \
    icu-libs \
    libzip \
    libpng \
    libxml2 \
    oniguruma \
    libpng-dev \
    libxml2-dev \
    icu-dev \
    oniguruma-dev \
    libzip-dev \
    && docker-php-ext-configure intl \
    && docker-php-ext-install -j"$(nproc)" \
        pdo_mysql \
        mbstring \
        exif \
        pcntl \
        bcmath \
        gd \
        intl \
        zip \
        opcache \
    && apk del --no-cache \
        libpng-dev \
        libxml2-dev \
        icu-dev \
        oniguruma-dev \
        libzip-dev

COPY --from=composer:2 /usr/bin/composer /usr/bin/composer
COPY docker/conf.d/opcache.ini /usr/local/etc/php/conf.d/zz-opcache.ini
COPY docker/entrypoint.sh /usr/local/bin/docker-entrypoint.sh

RUN chmod +x /usr/local/bin/docker-entrypoint.sh

WORKDIR /var/www/html

HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
    CMD SCRIPT_NAME=/ping SCRIPT_FILENAME=/ping REQUEST_METHOD=GET cgi-fcgi -bind -connect 127.0.0.1:9000 || exit 1

EXPOSE 9000

ENTRYPOINT ["/usr/local/bin/docker-entrypoint.sh"]
CMD ["php-fpm", "-F"]
