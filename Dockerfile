# Image de base légère
FROM nginx:alpine

# Métadonnées (Important pour le suivi en entreprise)
LABEL maintainer="Alexandre Tiana Aurelien"
LABEL version="2.0"

# Copie de toutes tes pages HTML (index.html et contact.html)
COPY *.html /usr/share/nginx/html/

# Le Healthcheck : Docker vérifie si le serveur répond vraiment
HEALTHCHECK --interval=30s --timeout=3s \
  CMD wget -q --spider http://localhost/ || exit 1
