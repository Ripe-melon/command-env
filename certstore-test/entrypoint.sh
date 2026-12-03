#!/bin/sh
set -e
echo "kfuser:${KFUSER_PASSWORD:?KFUSER_PASSWORD saknas}" | chpasswd
ssh-keygen -A
chown kfuser:kfuser /certs
if [ ! -f /certs/server.pem ]; then
  openssl req -x509 -newkey rsa:2048 -nodes -days 30 -subj "/CN=certstore-test" \
    -keyout /certs/server.key -out /certs/server.pem
  chown kfuser:kfuser /certs/server.pem /certs/server.key
  chmod 600 /certs/server.pem /certs/server.key
fi
/usr/sbin/sshd
exec nginx -g 'daemon off;'
