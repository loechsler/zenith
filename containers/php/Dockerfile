# Patch fixado: tag flutuante 8.5 pode ficar presa a uma versão vulnerável.
FROM php:8.5.14-fpm-bookworm

# Remove /var/www/html herdado da imagem oficial e fixa /var/www como diretório de trabalho.
# Sem isso, o bind mount pode propagar a pasta html para o host, poluindo www/.
RUN rm -rf /var/www/html
WORKDIR /var/www

# Dependências de sistema necessárias para compilar as extensões abaixo
RUN apt-get update && apt-get install -y --no-install-recommends \
    libfreetype6-dev \
    libjpeg62-turbo-dev \
    libpng-dev \
    libwebp-dev \
    libzip-dev \
    libonig-dev \
    libpq-dev \
    libicu-dev \
    libcurl4-openssl-dev \
    libfcgi-bin \
    && rm -rf /var/lib/apt/lists/*

# GD com suporte a Freetype, JPEG e WebP
RUN docker-php-ext-configure gd \
    --with-freetype \
    --with-jpeg \
    --with-webp

# Extensões PHP
RUN docker-php-ext-install -j$(nproc) \
    gd \
    zip \
    pdo_mysql \
    pdo_pgsql \
    intl \
    mbstring \
    curl

# Garante que a extensão pdo_pgsql seja carregada (PHP 8.5 pode não criar o ini automaticamente)
RUN docker-php-ext-enable pdo_pgsql

# Pool config do PHP-FPM — copia para /usr/local/etc/php-fpm.d/
# (a montagem de config/ é em conf.d/, que o PHP-FPM não lê)
COPY config/www.conf /usr/local/etc/php-fpm.d/www.conf
