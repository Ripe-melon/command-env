FROM nginx:1.27-alpine
RUN apk add --no-cache openssh sudo openssl \
 && adduser -D -s /bin/sh kfuser \
 && mkdir -p /certs \
 && echo 'kfuser ALL=(root) NOPASSWD: /usr/sbin/nginx -s reload' > /etc/sudoers.d/kfuser \
 && chmod 440 /etc/sudoers.d/kfuser \
 && sed -i 's/error\.log notice;/error.log warn;/' /etc/nginx/nginx.conf \
 && grep -q 'error.log warn;' /etc/nginx/nginx.conf
COPY nginx-site.conf /etc/nginx/conf.d/default.conf
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
ENTRYPOINT ["/entrypoint.sh"]
