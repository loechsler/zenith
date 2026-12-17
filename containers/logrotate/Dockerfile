# Patch fixado: evita que um build futuro traga outra versão sem decisão.
FROM alpine:3.24.1

RUN apk add --no-cache logrotate=3.22.0-r0

COPY logrotate.conf /etc/logrotate.conf
COPY entrypoint.sh /entrypoint.sh

RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
