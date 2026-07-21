FROM alpine:latest

RUN apk add --no-cache logrotate

COPY logrotate.conf /etc/logrotate.conf
COPY entrypoint.sh /entrypoint.sh

RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
