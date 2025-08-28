#!/bin/bash

# Edit the LOGIN variable in Makefile first

sed -i "s|login|${LOGIN}|g" srcs/.env
sed -i "s|login|${LOGIN}|g" srcs/requirements/nginx/conf/inception.conf
sed -i "s|login|${LOGIN}|g" srcs/requirements/nginx/Dockerfile