---
name: pr-description
description: Rédige une description de Pull Request structurée à partir du diff de la branche courante. À utiliser quand l'utilisateur ouvre une PR/MR, demande une "description de PR", un résumé de ses changements, ou un texte pour sa merge request.
---

# PR Description

Rédige une description de PR claire pour les relecteurs.

## Procédure
1. Détermine la base et le diff :
   - `git merge-base HEAD origin/main` (ou la branche par défaut réelle).
   - `git log <base>..HEAD --oneline` et `git diff <base>..HEAD --stat` puis le diff détaillé.
2. Structure la description :
   - **Titre** : concis, au format du dépôt (souvent Conventional Commits).
   - **## Résumé** : 1-3 phrases sur le quoi et le pourquoi.
   - **## Changements** : liste à puces des modifications notables, groupées par thème.
   - **## Comment tester** : étapes concrètes pour valider.
   - **## Captures / notes** : placeholders si UI.
   - **## Checklist** : tests ajoutés, doc à jour, pas de secret commité, breaking changes signalés.
3. Mentionne explicitement tout **breaking change** ou migration nécessaire.

## Règles
- Décris ce que le diff fait réellement, pas les intentions non implémentées.
- Reste factuel et bref ; les relecteurs survolent.
- Si `gh` est disponible et l'utilisateur le demande, propose `gh pr create` avec ce corps.
