---
name: changelog
description: Crée ou met à jour un CHANGELOG.md à partir de l'historique git. À utiliser quand l'utilisateur prépare une release, demande un changelog, des notes de version, ou veut résumer ce qui a changé depuis une version/tag.
---

# Changelog

Génère un changelog lisible au format "Keep a Changelog".

## Procédure
1. Trouve le point de départ :
   - Dernier tag : `git describe --tags --abbrev=0` puis `git log <tag>..HEAD --oneline`.
   - Sinon, demande la plage ou prends tout l'historique récent.
2. Classe les commits par catégorie :
   - **Added** (feat), **Changed** (refactor/perf), **Fixed** (fix), **Deprecated**, **Removed**, **Security**.
   - Ignore le bruit (`merge`, `wip`, formatage pur) ou regroupe-le.
3. Réécris chaque entrée en langage utilisateur (l'impact, pas le détail technique du commit).
4. Structure :
   ```
   ## [X.Y.Z] - AAAA-MM-JJ
   ### Added
   - ...
   ### Fixed
   - ...
   ```
5. Préprends la nouvelle section au CHANGELOG.md existant sans toucher aux versions passées.

## Règles
- Utilise la date du jour pour la version publiée, `## [Unreleased]` sinon.
- Respecte le SemVer pour suggérer le numéro de version (rupture = major, feat = minor, fix = patch).
- N'invente pas de changements absents de l'historique.
