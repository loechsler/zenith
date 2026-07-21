#!/bin/sh

while true; do
    logrotate -s /tmp/logrotate.status /etc/logrotate.conf
    sleep 3600
done
