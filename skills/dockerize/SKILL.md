---
name: dockerize
description: Conteneurise un projet en générant un Dockerfile optimisé, un .dockerignore et si besoin un docker-compose.yml. À utiliser quand l'utilisateur veut "dockeriser", créer une image Docker, un Dockerfile, ou faire tourner son app en conteneur.
---

# Dockerize

Crée une configuration Docker idiomatique et optimisée pour le projet.

## Procédure
1. Détecte le runtime et la commande de démarrage (manifeste, scripts, point d'entrée).
2. Écris un **Dockerfile multi-stage** quand c'est pertinent (build puis runtime léger) :
   - Image de base officielle et épinglée (`node:22-alpine`, `python:3.12-slim`...).
   - Copie des manifestes AVANT le code pour profiter du cache de couches lors de l'install des deps.
   - Utilisateur non-root (`USER`), `WORKDIR`, `EXPOSE` du bon port.
   - `CMD`/`ENTRYPOINT` corrects ; pas de `latest`.
3. Génère un `.dockerignore` (au minimum : `node_modules`, `.git`, `.env`, artefacts de build, caches).
4. Si l'app a des dépendances (DB, cache, etc.), génère un `docker-compose.yml` avec services, volumes nommés, variables d'environnement et `depends_on`.
5. Donne les commandes finales : `docker build -t <nom> .`, `docker run ...`, ou `docker compose up`.

## Règles
- Images minimales, layers ordonnés pour le cache, secrets jamais en dur (utiliser ARG/ENV ou compose env).
- Vérifie le port réellement écouté par l'app avant de l'exposer.
