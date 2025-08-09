# Mulai dari image PHP 8.3
FROM php:8.3-apache

# Set working directory
WORKDIR /var/www/html/public

# Update package repository dan install dependencies
RUN apt-get update && apt-get install -y \
    libzip-dev \
    libonig-dev \
    libmariadb-dev \
    unzip zip \
    curl \
    libpng-dev \
    libjpeg62-turbo-dev \
    libfreetype6-dev \
    zlib1g-dev \
    libxml2-dev \
    libcurl4-openssl-dev \
    pkg-config \
    libssl-dev \
    git \
    && docker-php-ext-configure gd --enable-gd --with-freetype --with-jpeg \
    && docker-php-ext-install -j$(nproc) gd \
    && docker-php-ext-install bcmath \
    && docker-php-ext-install pdo_mysql \
    && docker-php-ext-install mysqli \
    && docker-php-ext-install zip \
    && docker-php-ext-install exif \
    && docker-php-ext-install intl \
    && docker-php-ext-install opcache\
    && pecl install raphf \
    && echo extension=raphf.so > /usr/local/etc/php/conf.d/raphf.ini \
    && pecl install pecl_http \
    && echo extension=http.so > /usr/local/etc/php/conf.d/http.ini

# Install Composer
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

# Install Laravel dependencies

COPY ./src/composer.lock ./src/composer.json /var/www/html/
# RUN composer install --no-autoloader --no-scripts



RUN docker-php-ext-install bcmath \ 
    && docker-php-ext-install pdo_mysql \
    && docker-php-ext-install mysqli \
    #&& docker-php-ext-install mbstring \
    #&& docker-php-ext-install xml \
    #&& docker-php-ext-install ctype \
    #&& docker-php-ext-install json \
    && docker-php-ext-install bcmath \
    && docker-php-ext-install gd \
    && docker-php-ext-install zip \
    && docker-php-ext-install exif \
    #&& docker-php-ext-install curl \
    && docker-php-ext-install opcache
#&& docker-php-ext-install tokenizer \

# Enable Apache mod_rewrite
RUN a2enmod rewrite

# Disable open_basedir
RUN echo "open_basedir = Off" > /usr/local/etc/php/conf.d/disable-open-basedir.ini

# Salin semua file aplikasi ke dalam container

COPY ./src /var/www/html/
# Jalankan Composer autoload dan scripts
# RUN composer dump-autoload
# RUN composer run-script post-install-cmd

# Set permission untuk storage dan bootstrap/cache
RUN chown -R www-data:www-data /var/www/html/storage /var/www/html/bootstrap/cache
RUN docker-php-ext-configure gd --enable-gd --with-freetype --with-jpeg \
    && docker-php-ext-install -j$(nproc) gd

# Jalankan Apache pada startup
# FROM php:8.3-apache

# WORKDIR /var/www/html

# # Update package repository dan install dependencies
# RUN apt-get update && apt-get install -y \
#     libzip-dev \
#     libonig-dev \
#     libmariadb-dev \
#     unzip zip\
#     curl \
#     libpng-dev \
#     libjpeg62-turbo-dev \
#     libfreetype6-dev \
#     zlib1g-dev \
#     libxml2-dev \
#     libcurl4-openssl-dev \
#     pkg-config \
#     libssl-dev
# #apache2 \

# # Install PHP extensions
# RUN docker-php-ext-install bcmath \ 
#     && docker-php-ext-install pdo_mysql \
#     && docker-php-ext-install mysqli \
#     #&& docker-php-ext-install mbstring \
#     #&& docker-php-ext-install xml \
#     #&& docker-php-ext-install ctype \
#     #&& docker-php-ext-install json \
#     && docker-php-ext-install bcmath \
#     && docker-php-ext-install gd \
#     && docker-php-ext-install zip \
#     && docker-php-ext-install exif \
#     #&& docker-php-ext-install curl \
#     && docker-php-ext-install opcache \
#     #&& docker-php-ext-install tokenizer \
#     && pecl install raphf \
#     && echo extension=raphf.so > /usr/local/etc/php/conf.d/raphf.ini \
#     && pecl install pecl_http \
#     && echo extension=http.so > /usr/local/etc/php/conf.d/http.ini

# # Enable Apache mod_rewrite
# RUN a2enmod rewrite

# # Disable open_basedir
# RUN echo "open_basedir = Off" > /usr/local/etc/php/conf.d/disable-open-basedir.ini

# # Install Composer
# COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

# RUN docker-php-ext-configure gd --enable-gd --with-freetype --with-jpeg \
#     && docker-php-ext-install -j$(nproc) gd
# # Jalankan Apache pada startup
# # CMD ["apachectl", "-D", "FOREGROUND"]
