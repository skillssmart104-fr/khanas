---
name: smart-gitignore
description: Génère un fichier .gitignore adapté aux technologies réellement présentes dans le projet. À utiliser quand l'utilisateur demande un .gitignore, veut exclure des fichiers du suivi git, ou se plaint que des fichiers indésirables sont versionnés.
---

# Smart .gitignore

Construit un `.gitignore` ciblé, sans copier-coller un fichier générique de 500 lignes.

## Procédure
1. Détecte les écosystèmes présents :
   - Node : `package.json` → `node_modules/`, `dist/`, `.next/`, `*.log`, `coverage/`
   - Python : `pyproject.toml`/`requirements.txt` → `__pycache__/`, `*.pyc`, `.venv/`, `.pytest_cache/`, `*.egg-info/`
   - Java/Gradle/Maven → `target/`, `build/`, `*.class`, `.gradle/`
   - Go → binaires, `vendor/` (si non versionné)
   - Rust → `target/`
2. Ajoute toujours :
   - Secrets : `.env`, `.env.*` (mais garde `.env.example`), `*.pem`, `*.key`
   - OS/éditeurs : `.DS_Store`, `Thumbs.db`, `.idea/`, `.vscode/` (sauf settings partagés), `*.swp`
3. Si un `.gitignore` existe déjà, **fusionne** sans dupliquer, en regroupant par section commentée.
4. Si des fichiers indésirables sont déjà suivis, propose : `git rm -r --cached <chemin>` (sans supprimer du disque).

## Règles
- N'ajoute que des règles pertinentes pour CE projet.
- Commente chaque section (`# Node`, `# Python`, `# Secrets`...).
