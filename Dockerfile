FROM ubuntu:latest
RUN apt-get update \
    && apt-get install -y --no-install-recommends nginx \
    && rm -f /etc/nginx/sites-enabled/default \
    && rm -rf /var/lib/apt/lists/*
COPY index.html /var/www/mysite/index.html
COPY mysite.conf /etc/nginx/conf.d/mysite.conf
RUN nginx -t
EXPOSE 80
ENTRYPOINT ["/usr/sbin/nginx", "-g", "daemon off;"]
