# Image de base spécialement conçue pour OpenShift
FROM registry.redhat.io/ubi8/httpd-24
# Alternative : FROM quay.io/sclorg/httpd-24:latest

# Copier vos fichiers
COPY pages /var/www/html
COPY cert /etc/httpd/conf.d/ssl.crt/
COPY cert /etc/httpd/conf.d/ssl.key/

# Activer SSL et configurer les certificats
RUN echo "LoadModule ssl_module modules/mod_ssl.so" >> /etc/httpd/conf.modules.d/00-ssl.conf && \
    echo "Listen 8443" >> /etc/httpd/conf/httpd.conf && \
    echo "SSLCertificateFile /etc/httpd/conf.d/ssl.crt/cours-oc.crt" >> /etc/httpd/conf.d/ssl.conf && \
    echo "SSLCertificateKeyFile /etc/httpd/conf.d/ssl.key/cours-oc.key" >> /etc/httpd/conf.d/ssl.conf

# Exposer les ports
EXPOSE 8080 8443

# La commande par défaut est déjà adaptée
CMD ["/usr/bin/run-httpd"]