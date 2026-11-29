#!/bin/bash

set -e

export DEBIAN_FRONTEND=noninteractive

apt-get update -y

apt-get install -y apache2 \
  mariadb-server \
  php \
  php-mysql \
  php-curl \
  php-gd \
  php-mbstring \
  php-xml \
  php-zip \
  curl \
  unzip
  systemctl enable --now apache2
systemctl enable --now mariadb

DB_NAME="wordpress"
DB_USER="wpuser"
DB_PASSWORD=$(openssl rand -hex 24)

mariadb <<EOF
CREATE DATABASE IF NOT EXISTS ${DB_NAME};
CREATE USER IF NOT EXISTS '${DB_USER}'@'localhost' IDENTIFIED BY '${DB_PASSWORD}';
GRANT ALL PRIVILEGES ON ${DB_NAME}.* TO '${DB_USER}'@'localhost';
FLUSH PRIVILEGES;
EOF

cd /tmp

curl -fL https://wordpress.org/latest.tar.gz -o wordpress.tar.gz

tar -xzf wordpress.tar.gz

rm -f /var/www/html/index.html

cp -a /tmp/wordpress/. /var/www/html/

chown -R www-data:www-data /var/www/html/

find /var/www/html/ -type d -exec chmod 755 {} \;

find /var/www/html/ -type f -exec chmod 644 {} \;
cd /var/www/html

cp wp-config-sample.php wp-config.php

sed -i "s/database_name_here/${DB_NAME}/" wp-config.php

sed -i "s/username_here/${DB_USER}/" wp-config.php

sed -i "s/password_here/${DB_PASSWORD}/" wp-config.php

curl -fsSL https://api.wordpress.org/secret-key/1.1/salt/ \
  -o /tmp/wp-salts

sed -i "/define( 'AUTH_KEY'/,/define( 'NONCE_SALT'/d" wp-config.php

sed -i "/Authentication unique keys and salts/r /tmp/wp-salts" wp-config.php

rm -f /tmp/wp-salts

chown root:www-data wp-config.php

chmod 640 wp-config.php

systemctl restart apache2