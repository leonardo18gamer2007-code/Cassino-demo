FROM php:8.3-apache

RUN apt-get update && apt-get install -y --no-install-recommends \
      libfreetype6-dev libjpeg62-turbo-dev libpng-dev libzip-dev \
      libcurl4-openssl-dev libonig-dev libicu-dev default-mysql-client unzip \
    && docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install -j"$(nproc)" mysqli pdo_mysql mbstring gd zip curl exif intl \
    && a2enmod rewrite headers expires deflate \
    && rm -rf /var/lib/apt/lists/*

RUN { \
      echo 'date.timezone=America/Sao_Paulo'; \
      echo 'upload_max_filesize=32M'; \
      echo 'post_max_size=40M'; \
      echo 'memory_limit=256M'; \
      echo 'max_execution_time=120'; \
      echo 'max_input_vars=5000'; \
    } > /usr/local/etc/php/conf.d/site.ini

WORKDIR /var/www/html
COPY docker/apache-vhost.conf /etc/apache2/sites-available/000-default.conf
RUN chown -R www-data:www-data /var/www/html

EXPOSE 80
