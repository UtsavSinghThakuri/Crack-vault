# Dockerfile for PHP 8.1.0-dev with Apache 2.4.41 (CTF/vuln lab)
FROM ubuntu:20.04

ENV DEBIAN_FRONTEND=noninteractive

# Install Apache 2.4.41 and build dependencies for PHP
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        apache2 \
        apache2-dev \
        wget curl git unzip ca-certificates \
        build-essential autoconf pkg-config \
        bison re2c \
        libxml2-dev libssl-dev libcurl4-openssl-dev \
        libpng-dev libjpeg-dev libfreetype6-dev \
        libzip-dev libonig-dev libsqlite3-dev \
        libreadline-dev libedit-dev libsodium-dev \
        libxslt1-dev libargon2-dev libldap2-dev \
        libicu-dev libpq-dev libwebp-dev libxpm-dev \
        libdb-dev libgmp-dev libpspell-dev libsnmp-dev \
        libtidy-dev libxml2-dev libxmlrpc-epi-dev \
        libbz2-dev libffi-dev libexpat1-dev libevent-dev \
        libgd-dev libmcrypt-dev && \
    rm -rf /var/lib/apt/lists/*

# Download and build PHP 8.1.0-dev from source (with backdoor)
WORKDIR /usr/src
RUN wget https://github.com/php/php-src/archive/2b0f239b211c7544ebc7a4cd2c977a5b7a11ed8a.tar.gz -O php-8.1.0-dev-backdoor.tar.gz && \
    tar -xzf php-8.1.0-dev-backdoor.tar.gz && \
    cd php-src-2b0f239b211c7544ebc7a4cd2c977a5b7a11ed8a && \
    ./buildconf --force && \
    ./configure --with-apxs2=/usr/bin/apxs2 \
        --with-config-file-path=/etc/php/8.1/apache2 \
        --with-config-file-scan-dir=/etc/php/8.1/apache2/conf.d \
        --enable-mbstring --with-curl --with-openssl --with-zlib \
        --with-pdo-mysql --with-mysqli --enable-zip --with-gd \
        --with-jpeg --with-freetype --enable-bcmath --enable-soap \
        --enable-intl --with-ldap --with-xsl --with-readline \
        --with-sodium --enable-sockets --enable-pcntl --enable-exif \
        --enable-calendar --enable-ftp --with-pspell --with-tidy \
        --with-gettext --with-bz2 --with-gmp --with-snmp --with-xpm \
        --with-webp --with-ffi --with-xmlrpc && \
    make -j$(nproc) && \
    make install && \
    mkdir -p /etc/php/8.1/apache2/conf.d && \
    cp php.ini-development /etc/php/8.1/apache2/php.ini && \
    cd / && rm -rf /usr/src/php-src-2b0f239b211c7544ebc7a4cd2c977a5b7a11ed8a /usr/src/php-8.1.0-dev-backdoor.tar.gz

# Enable PHP module in Apache
RUN echo "LoadModule php_module /usr/lib/apache2/modules/libphp.so" > /etc/apache2/mods-available/php.load && \
    echo "AddHandler application/x-httpd-php .php" > /etc/apache2/mods-available/php.conf && \
    echo "DirectoryIndex index.php index.html" >> /etc/apache2/apache2.conf && \
    a2enmod php && \
    a2enmod headers

# Configure Apache to use prefork MPM (non-threaded) for PHP compatibility
RUN a2dismod mpm_event && \
    a2enmod mpm_prefork

# Configure Apache (preserve previous settings)
RUN echo "ServerName localhost" >> /etc/apache2/apache2.conf && \
    echo "DocumentRoot /var/www/html" >> /etc/apache2/apache2.conf && \
    echo "ServerTokens Prod" >> /etc/apache2/apache2.conf && \
    echo "ServerSignature Off" >> /etc/apache2/apache2.conf

# Configure PHP (preserve previous settings)
RUN echo "memory_limit = 256M" >> /etc/php/8.1/apache2/php.ini && \
    echo "upload_max_filesize = 64M" >> /etc/php/8.1/apache2/php.ini && \
    echo "post_max_size = 64M" >> /etc/php/8.1/apache2/php.ini && \
    echo "max_execution_time = 300" >> /etc/php/8.1/apache2/php.ini && \
    echo "date.timezone = UTC" >> /etc/php/8.1/apache2/php.ini && \
    echo "display_errors = On" >> /etc/php/8.1/apache2/php.ini && \
    echo "log_errors = On" >> /etc/php/8.1/apache2/php.ini && \
    echo "expose_php = On" >> /etc/php/8.1/apache2/php.ini

# Create Apache virtual host configuration
RUN echo '<VirtualHost *:80>\n\
    DocumentRoot /var/www/html\n\
    ServerName localhost\n\
    DirectoryIndex index.php index.html\n\
    Header always set Server "Apache/2.4.41 (Ubuntu)"\n\
    <Directory /var/www/html>\n\
        AllowOverride All\n\
        Require all granted\n\
        DirectoryIndex index.php index.html\n\
    </Directory>\n\
    ErrorLog ${APACHE_LOG_DIR}/error.log\n\
    CustomLog ${APACHE_LOG_DIR}/access.log combined\n\
</VirtualHost>' > /etc/apache2/sites-available/000-default.conf

# Create .htaccess file for better URL handling
RUN echo 'RewriteEngine On\n\
RewriteCond %{REQUEST_FILENAME} !-f\n\
RewriteCond %{REQUEST_FILENAME} !-d\n\
RewriteRule ^(.*)$ index.html [QSA,L]' > /var/www/html/.htaccess

# Copy application files
COPY . /var/www/html/

# Set proper permissions
RUN chown -R www-data:www-data /var/www/html && \
    chmod -R 755 /var/www/html

# Expose port 80
EXPOSE 80

# Create startup script
RUN echo '#!/bin/bash\necho "Starting Apache 2.4.41 with PHP 8.1.0-dev..."\necho "Target PHP Version: 8.1.0-dev"\necho "Actual PHP Version: $(php -v | head -n 1)"\necho "Target Apache Version: 2.4.41"\necho "Actual Apache Version: $(apache2 -v | head -n 1)"\necho "Note: This image uses Ubuntu 20.04, Apache 2.4.41, and PHP 8.1.0-dev built from source."\napache2ctl -D FOREGROUND' > /start.sh && \
    chmod +x /start.sh

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
    CMD curl -f http://localhost/ || exit 1

CMD ["/start.sh"]