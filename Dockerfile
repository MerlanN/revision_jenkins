FROM ubuntu/apache2
COPY pages /var/www/html
COPY cert /etc/apache2/cert
RUN sed -i "s/Listen 80/Listen 8080/" /etc/apache2/ports.conf
RUN sed -i "s/Listen 443/Listen 8443/" /etc/apache2/ports.conf
RUN a2enmod ssl
RUN sed -i "s|customLog .*|customLog /var/www/html/logs|" /etc/apache2/sites-available/default-ssl.conf
RUN sed -i "s|errorLog .*|errorLog /var/www/html/logs|" /etc/apache2/sites-available/default-ssl.conf
RUN sed -i "s|<VirtualHost *:443>|<VirtualHost *:8443>|" /etc/apache2/sites-available/default-ssl.conf
RUN sed -i "s|SSLCertificateFile.*|SSLCertificateFile      /etc/apache2/cert/cours-oc.crt|" /etc/apache2/sites-available/default-ssl.conf
RUN sed -i "s|SSLCertificateFile.*|SSLCertificateFile      /etc/apache2/cert/cours-oc.crt|" /etc/apache2/sites-available/default-ssl.conf
RUN sed -i "s|SSLCertificateKeyFile.*|SSLCertificateKeyFile      /etc/apache2/cert/cours-oc.key|" /etc/apache2/sites-available/default-ssl.conf
RUN a2ensite default-ssl.conf
RUN service apache2 restart
EXPOSE 8443
EXPOSE 8080
CMD ["apache2ctl", "-D", "FOREGROUND"]