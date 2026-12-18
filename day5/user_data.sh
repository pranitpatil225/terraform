#!/bin/bash
dnf update -y
dnf install nginx -y
systemctl start nginx
systemctl enable nginx
rm -rf /usr/share/nginx/html/*
echo <h1> hello $HOSTNAME </h1> > /usr/share/nginx/html/index.html
systemctl restart nginx