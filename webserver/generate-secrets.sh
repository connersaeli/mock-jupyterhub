#!/usr/bin/env bash

generate_keys () {
    openssl genrsa -out webserver/$1-private.pem 4096
    openssl rsa -in webserver/$1-private.pem -pubout > webserver/$1-public.pem 
}


# Generate webserver SSL certicates
openssl genrsa -out webserver/xdmod.key -rand /proc/cpuinfo:/proc/filesystems:/proc/interrupts:/proc/ioports:/proc/uptime 2048
openssl req -new -key webserver/xdmod.key -x509 -sha256 -days 365 -set_serial $RANDOM -extensions v3_req -out webserver/xdmod.crt -subj "/C=XX/L=Default City/O=Default Company Ltd"
openssl dhparam -out webserver/dhparam.pem 2048

# Generate JSON Web Token public and private keys
generate_keys "xdmod"
generate_keys "jupyterhub"
