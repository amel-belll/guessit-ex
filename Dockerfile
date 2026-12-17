# Image officielle de Node.js 26, version allégée
FROM node:26-slim

# Dossier de travail dans le conteneur
WORKDIR /guessit

# Installer d'abord les dépendances (meilleure utilisation du cache)
COPY package.json package-lock.json ./
RUN npm ci

# Copier le reste du projet
COPY ./ ./

# Mode production
ENV NODE_ENV=production

# Utilisateur sans privilèges (fourni par l'image)
USER node

# Lancer l'application
CMD ["node", "server.js"]