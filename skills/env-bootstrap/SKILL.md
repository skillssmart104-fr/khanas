---
name: env-bootstrap
description: Détecte le type d'un projet, installe ses dépendances et le lance. À utiliser quand l'utilisateur vient de cloner/ouvrir un projet, demande "comment lancer ce projet", "installe les dépendances", ou veut démarrer l'app pour la première fois.
---

# Env Bootstrap

Met un projet en état de marche, du clone au lancement.

## Procédure
1. **Détecte** l'écosystème via les manifestes :
   - `package.json` → Node (regarde le champ `packageManager`, les lockfiles `pnpm-lock.yaml`/`yarn.lock`/`package-lock.json`).
   - `pyproject.toml`/`requirements.txt` → Python (poetry/uv/pip + venv).
   - `go.mod` → Go, `Cargo.toml` → Rust, `composer.json` → PHP, `Gemfile` → Ruby.
2. Vérifie les **versions de runtime** requises (`engines`, `.nvmrc`, `.python-version`) et signale les écarts.
3. **Installe** avec le bon gestionnaire (respecte le lockfile : `npm ci`, `pnpm i --frozen-lockfile`, `pip install -r`, `go mod download`...).
4. **Configuration** : s'il existe un `.env.example`, copie-le en `.env` et liste les variables à remplir (ne devine pas les secrets).
5. **Lance** : trouve la commande de dev (`npm run dev`, `uvicorn`, `go run`...) et démarre. Indique l'URL/port.

## Règles
- Préfère les commandes reproductibles basées sur le lockfile.
- Ne lance pas de commande destructive ; demande avant toute migration de base de données.
- Si une étape échoue, diagnostique l'erreur avant de continuer.
