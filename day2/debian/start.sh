#!/bin/bash

# Start Nginx
nginx -g "daemon off;" &

# Start exporter
nginx-prometheus-exporter -nginx.scrape-uri=http://localhost/nginx_status &
wait -n
