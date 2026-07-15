FROM ubuntu/apache2
COPY pages /var/www/html
COPY cert /etc/apache2/cert
RUN a2enmod ssl
RUN sed -i "s|SSLCertificateFile.*|SSLCertificateFile      /etc/apache2/cert/ingress-ctrl-apache-vh.crt|" /etc/apache2/sites-available/default-ssl.conf
RUN sed -i "s|SSLCertificateKeyFile.*|SSLCertificateKeyFile      /etc/apache2/cert/ingress-ctrl-apache-vh.key|" /etc/apache2/sites-available/default-ssl.conf
RUN a2ensite default-ssl.conf
CMD ["apache2ctl", "-D", "FOREGROUND"]