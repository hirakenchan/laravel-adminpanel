FROM php:7.4-fpm

# OS packages & PHP extensions (Laravelでよく使うものをまとめて)
RUN apt-get update && apt-get install -y \
    git unzip libzip-dev libonig-dev libxml2-dev \
    libpng-dev libjpeg62-turbo-dev libfreetype6-dev \
  && docker-php-ext-configure gd --with-freetype --with-jpeg \
  && docker-php-ext-install -j$(nproc) \
    pdo_mysql mbstring zip exif pcntl bcmath gd \
  && apt-get clean && rm -rf /var/lib/apt/lists/*

# Composer（Laravel6時代と相性の良いComposer2.2系）
COPY --from=composer:2.2 /usr/bin/composer /usr/bin/composer

WORKDIR /var/www

# ちょい便利設定（任意）
RUN echo "memory_limit=512M" > $PHP_INI_DIR/conf.d/zz-custom.ini \
 && echo "upload_max_filesize=64M" >> $PHP_INI_DIR/conf.d/zz-custom.ini \
 && echo "post_max_size=64M" >> $PHP_INI_DIR/conf.d/zz-custom.ini