#!/bin/bash

openssl dhparam -out dh.pem 2048
openssl req -newkey rsa:2048 -nodes -keyout key.pem -x509 -days 10000 -out cert.pem -subj "/C=PL/ST=LODZKIE/L=Lodz/O=Beast/CN=www.example.com"