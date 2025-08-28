FROM    debian:bullseye

RUN     apt update && \
        apt install -y php7.4-fpm php-mysql mariadb-client wget

RUN     wget https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar && \
        chmod +x wp-cli.phar && \
        mv wp-cli.phar /usr/local/bin/

RUN     sed -i 's|listen = /run/php/php7.4-fpm.sock|listen = 9000|g' /etc/php/7.4/fpm/pool.d/www.conf

COPY    conf/configure-wordpress.sh /tmp
RUN     chmod +x /tmp/configure-wordpress.sh

WORKDIR /var/www/html/wordpress

RUN mkdir -p /run/php

ENTRYPOINT [ "sh", "/tmp/configure-wordpress.sh" ]