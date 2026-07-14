FROM ubuntu/apache2
COPY pages /var/www/html
COPY cert /etc/apache2/cert
RUN sed -i "s/Listen 80/Listen 8080/" /etc/apache2/ports.conf
RUN sed -i "s/Listen 443/Listen 8443/" /etc/apache2/ports.conf
RUN a2enmod ssl
RUN a2disconf other-vhosts-access-log
RUN sed -i "s|CustomLog .*|CustomLog '/dev/stdout' combined|" /etc/apache2/sites-available/000-default.conf
RUN sed -i "s|ErrorLog .*|ErrorLog '/dev/stderr'|" /etc/apache2/sites-available/000-default.conf
RUN sed -i "s|CustomLog .*|CustomLog '/dev/stdout' combined|" /etc/apache2/sites-available/default-ssl.conf
RUN sed -i "s|ErrorLog .*|ErrorLog '/dev/stderr'|" /etc/apache2/sites-available/default-ssl.conf
RUN sed -i "s|<VirtualHost *:443>|<VirtualHost *:8443>|" /etc/apache2/sites-available/default-ssl.conf
RUN sed -i "s|SSLCertificateFile.*|SSLCertificateFile      /etc/apache2/cert/cours-oc.crt|" /etc/apache2/sites-available/default-ssl.conf
RUN sed -i "s|SSLCertificateFile.*|SSLCertificateFile      /etc/apache2/cert/cours-oc.crt|" /etc/apache2/sites-available/default-ssl.conf
RUN sed -i "s|SSLCertificateKeyFile.*|SSLCertificateKeyFile      /etc/apache2/cert/cours-oc.key|" /etc/apache2/sites-available/default-ssl.conf
RUN a2ensite default-ssl.conf
EXPOSE 8443
EXPOSE 8080
CMD ["apache2ctl", "-D", "FOREGROUND"]