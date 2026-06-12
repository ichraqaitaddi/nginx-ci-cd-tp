# On utilise une image de base déjà prête contenant Nginx
# Nginx est un serveur web qui permet d'afficher des pages HTML
FROM nginx:latest

# On copie notre fichier de configuration personnalisé de Nginx
# vers le fichier de configuration par défaut du conteneur
# Cela permet de contrôler le comportement du serveur (port, dossier, etc.)
COPY nginx.conf /etc/nginx/nginx.conf

# On copie notre page web (index.html)
# vers le dossier utilisé par Nginx pour afficher les sites web
# C'est ici que Nginx va chercher les fichiers à afficher dans le navigateur
COPY index.html /usr/share/nginx/html/index.html