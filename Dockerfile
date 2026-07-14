FROM quay.io/sclorg/httpd-24:latest

# Copier les pages web
COPY pages /var/www/html/

# Copier les certificats dans le répertoire attendu par le script 40-ssl-certs.sh
# L'image détecte automatiquement la présence de ces fichiers et active SSL sur le port 8443
COPY cert/cours-oc.crt /etc/httpd/conf.d/ssl.crt/
COPY cert/cours-oc.key /etc/httpd/conf.d/ssl.key/

# (Optionnel) Si vous voulez forcer le nom d'hôte pour le certificat, définissez cette variable d'environnement
# ENV SERVER_NAME=mon-domaine.com

# Les ports sont déjà exposés par l'image, vous pouvez les ré-exposer pour plus de clarté
EXPOSE 8080 8443

# La commande de démarrage par défaut est déjà parfaite
# CMD ["/usr/bin/run-httpd"]