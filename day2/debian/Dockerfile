FROM debian:unstable-slim

RUN apt-get update && apt-get install -y nginx curl wget && \
    rm -rf /var/lib/apt/lists/*

# Prometheus exporter
RUN wget https://github.com/nginxinc/nginx-prometheus-exporter/releases/download/v1.3.0/nginx-prometheus-exporter_1.3.0_linux_amd64.tar.gz && \
    tar -xvzf nginx-prometheus-exporter_1.3.0_linux_amd64.tar.gz && \
    mv nginx-prometheus-exporter /usr/local/bin/ && \
    rm nginx-prometheus-exporter_1.3.0_linux_amd64.tar.gz

RUN rm -f /etc/nginx/sites-enabled/default
# Copia HTML
COPY index.html /var/www/html/

# Copia config do nginx
COPY default.conf /etc/nginx/conf.d/default.conf

WORKDIR /var/www/html
ENV APP_DEB=1.0.0

EXPOSE 80
EXPOSE 9113

# Script que inicia Nginx + Exporter
COPY start.sh /start.sh
RUN chmod +x /start.sh

ENTRYPOINT ["/start.sh"]

HEALTHCHECK --interval=3s --timeout=3s CMD curl -f http://localhost/health || exit 1
