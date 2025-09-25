# Use an official PHP 7.4 image with Apache
FROM php:7.4-apache

# Install system dependencies
RUN apt-get update && apt-get install -y \
    libzip-dev \
    zip \
    libpng-dev \
    libjpeg-dev \
    libfreetype6-dev \
    libonig-dev \
    libcurl4-openssl-dev \
    && rm -rf /var/lib/apt/lists/*

# Install required PHP extensions
RUN docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install -j$(nproc) gd \
    && docker-php-ext-install pdo pdo_mysql mysqli zip mbstring curl

# Enable Apache's mod_rewrite
RUN a2enmod rewrite

# Copy custom PHP configuration
COPY custom.ini /usr/local/etc/php/conf.d/custom.ini

# Create and set permissions for PHP error log
RUN touch /var/log/apache2/php_errors.log && \
    chown www-data:www-data /var/log/apache2/php_errors.log

# Set the working directory
WORKDIR /var/www/html

# Copy application files
COPY . /var/www/html/

# Change ownership of the files to the Apache user
RUN chown -R www-data:www-data /var/www/html/

# Expose port 80
EXPOSE 80