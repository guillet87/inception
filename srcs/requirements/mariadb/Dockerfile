FROM    debian:bullseye

RUN     apt update && \
        apt install -y mariadb-server

COPY    conf/configure-mariadb.sh /tmp
RUN     chmod +x /tmp/configure-mariadb.sh

RUN     sed -i 's|bind-address            = 127.0.0.1|bind-address = 0.0.0.0|g' /etc/mysql/mariadb.conf.d/50-server.cnf

ENTRYPOINT [ "sh", "/tmp/configure-mariadb.sh"]