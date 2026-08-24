FROM ubuntu:24.04

RUN apt-get update \
    && apt-get install -y apache2 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /var/www/html

COPY . /var/www/html/

EXPOSE 80

CMD ["apache2ctl", "-D", "foreground"]