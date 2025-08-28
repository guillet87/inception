#!/bin/sh

echo "[WP config] Setting up wordpress"

echo "[WP config] Waiting for mariadb..."
while ! mariadb -h${DB_HOST} -u${WP_DB_USER} -p${WP_DB_PASS} ${WP_DB_NAME};
do
    sleep 3
done
echo "[WP config] Mariadb is ready"

if [ -f ${WP_PATH}/wp-config.php ] 
then
    echo "[WP config] Wordpress already configured"
else
    echo "[WP config] Downloading and configuring wordpress"
    wp-cli.phar cli update
    wp-cli.phar core download --allow-root
    wp-cli.phar config create --dbname=${WP_DB_NAME} --dbuser=${WP_DB_USER} --dbpass=${WP_DB_PASS} --dbhost=${DB_HOST} --path=${WP_PATH} --allow-root
    wp-cli.phar core install --url=${NGINX_HOST} --title=${WP_TITLE} --admin_user=${WP_ADMIN} --admin_password=${WP_ADMIN_PWD} --admin_email=${WP_ADMIN_EMAIL} --path=${WP_PATH} --allow-root
    wp-cli.phar user create ${WP_USER} ${WP_USER_EMAIL} --user_pass=${WP_USER_PASS} --role=subscriber --path=${WP_PATH} --allow-root
    wp-cli.phar theme install saaslauncher --path=${WP_PATH} --activate --allow-root
fi

echo "[WP config] Starting wordpress fastCGI on port 9000"
exec /usr/sbin/php-fpm7.4 -F -R