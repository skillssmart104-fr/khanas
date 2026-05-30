---
name: api-docs
description: Documente une API HTTP/REST — endpoints, paramètres, réponses, et génère une spec OpenAPI. À utiliser quand l'utilisateur veut documenter son API, produire un fichier OpenAPI/Swagger, ou décrire ses routes/endpoints.
---

# API Docs

Documente une API à partir du code des routes, sans rien inventer.

## Procédure
1. Trouve les définitions de routes (Express, FastAPI, Flask, Spring, Gin...) et les schémas de données.
2. Pour chaque endpoint, recense :
   - Méthode + chemin (`GET /users/{id}`).
   - Paramètres : path, query, headers, body — avec types et obligatoires/optionnels.
   - Codes de réponse (200, 400, 401, 404, 500) et forme du corps de réponse.
   - Authentification requise.
3. Produis la doc dans le format demandé :
   - **Markdown** lisible (tableaux par endpoint + exemples `curl`).
   - **OpenAPI 3.1** (YAML) : `paths`, `components/schemas`, `securitySchemes`.
4. Inclus au moins un exemple de requête et de réponse réaliste par endpoint.

## Règles
- Tout doit provenir du code réel ; marque `TODO` les comportements non déterminables.
- Réutilise les schémas via `$ref` plutôt que de les dupliquer.
- Garde la doc synchronisée : signale les divergences entre code et doc existante.
