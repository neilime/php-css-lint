ARG PHP_TAG=cli-trixie

FROM php:${PHP_TAG}

# FIXME: Use the next PCOV release with PHP 8.6 support.
# https://github.com/krakjoe/pcov/issues/138
ARG PCOV_COMMIT=c96a5742073e1c42e1d519f5b64bcfce28b1c644
ARG PCOV_SHA256=b5a38c69d062f31eb5774c89f1fb403f61e9ae3d979eb859f76aa8156ef0a32d

WORKDIR /usr/src/pcov

# PHP 8.6 images no longer include PECL or mbstring.
RUN --mount=type=cache,target=/var/cache/apt \
    apt-get update -q && \
    apt-get install -yq --no-install-recommends \
        git=1:2.47.3-0+deb13u1 \
        libonig-dev=6.9.9-1+b1 \
        unzip=6.0-29+deb13u1 && \
    rm -rf /var/lib/apt/lists/* && \
    if ! php -r 'exit(extension_loaded("mbstring") ? 0 : 1);'; then \
        docker-php-ext-install mbstring; \
    fi && \
    curl -fsSL "https://codeload.github.com/krakjoe/pcov/tar.gz/${PCOV_COMMIT}" -o pcov.tar.gz && \
    echo "${PCOV_SHA256}  pcov.tar.gz" > pcov.sha256 && sha256sum --check pcov.sha256 && \
    tar -xzf pcov.tar.gz --strip-components=1 && \
    phpize && ./configure --enable-pcov && make -j4 && make install && \
    docker-php-ext-enable pcov && \
    rm -rf /usr/src/pcov

RUN echo 'memory_limit=512M' > /usr/local/etc/php/conf.d/docker-php-memlimit.ini

COPY --from=composer:2.11.4 /usr/bin/composer /usr/local/bin/composer

ARG UID=1000
ARG GID=1000
RUN usermod --uid "$UID" www-data && groupmod --gid "$GID" www-data && chown www-data:www-data /var/www
USER ${UID}:${GID}
WORKDIR /var/www/html

HEALTHCHECK CMD ["php", "-r", "exit(extension_loaded('mbstring') && extension_loaded('pcov') ? 0 : 1);"]
