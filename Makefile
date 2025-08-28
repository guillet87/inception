# Edit login before launching !
LOGIN =		login
DOMAIN =	${LOGIN}.42.fr
DATA_PATH = /home/${LOGIN}/data
ENV =		LOGIN=${LOGIN} DATA_PATH=${DATA_PATH} DOMAIN=${LOGIN}.42.fr 

all: up

up: setup
	 ${ENV} docker compose -f ./srcs/docker-compose.yml up -d --build

down:
	${ENV} docker compose -f ./srcs/docker-compose.yml down

start:
	${ENV} docker compose -f ./srcs/docker-compose.yml start

stop:
	${ENV} docker compose -f ./srcs/docker-compose.yml stop

status:
	cd srcs && ${ENV} docker compose ps && cd ..

logs:
	cd srcs && ${ENV} docker compose logs && cd ..

setup:
	${ENV} ./srcs/configure-login.sh
	${ENV} ./srcs/configure-hosts.sh
	sudo mkdir -p ${DATA_PATH}
	sudo mkdir -p ${DATA_PATH}/mariadb-data
	sudo mkdir -p ${DATA_PATH}/wordpress-data

clean:
	sudo rm -rf ${DATA_PATH}

fclean: clean
	${ENV} ./srcs/anonymize-login.sh
	${ENV} docker compose -f ./srcs/docker-compose.yml down -v --remove-orphans
	${ENV} docker system prune -f -a --volumes

.PHONY: all up down start stop status logs setup clean fclean
