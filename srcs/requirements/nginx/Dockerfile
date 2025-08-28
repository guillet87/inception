FROM    debian:bullseye

RUN     apt update && \
        apt install -y nginx openssl

COPY    conf/inception.conf /etc/nginx/conf.d/
COPY    conf/nginx.conf /etc/nginx/

RUN     openssl req -x509 -nodes -days 365 -newkey rsa:2048\
                -keyout /etc/ssl/private/nginx-selfsigned.key\
                -out /etc/ssl/certs/nginx-selfsigned.crt\
                -subj "/C=FR/ST=PO/L=Perpignan/O=42Network/OU=42Perpignan/CN=login.42.fr"

RUN ls -l /etc/ssl/certs/
RUN ls -l /etc/ssl/private/ 

ENTRYPOINT ["nginx"]

CMD ["-g", "daemon off;"]