FROM ubuntu:20.04

LABEL maintainer="jxopsti"

RUN apt-get update && apt-get install -y nginx curl && rm -rf /var/lib/apt/lists/*

EXPOSE 80

ADD https://github.com/nginxinc/nginx-prometheus-exporter/releases/download/v1.3.0/nginx-prometheus-exporter_1.3.0_linux_amd64.tar.gz /root/node-exporter \ 


COPY index.html /var/www/html/
WORKDIR /var/www/html
ENV APP_VER=2.0.0

ENTRYPOINT [ "nginx" ]
CMD [ "-g", "daemon off;"]

HEALTHCHECK --interval=10s --timeout=3s CMD curl -f http://localhost/ || exit 1
