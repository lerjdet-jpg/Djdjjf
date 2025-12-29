# Utiliser l'image officielle Python 3.8-slim
FROM python:3.8-slim

# Définir le répertoire de travail
WORKDIR /app

# Mettre à jour apt-get et installer tmate et autossh
RUN apt-get update && apt-get install -y \
    tmate \
    autossh \
    && apt-get clean

# Installer JupyterLab sans utiliser de cache
RUN pip install --no-cache-dir jupyterlab

# Définir la variable d'environnement pour le port
ENV PORT 8080

# Exposer le port 8080 pour accéder à JupyterLab
EXPOSE 8080

# Créer un script pour démarrer les deux processus simultanément
COPY start.sh /start.sh
RUN chmod +x /start.sh

# Lancer le script
CMD ["/start.sh"]
