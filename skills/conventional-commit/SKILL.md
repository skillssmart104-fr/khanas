---
name: conventional-commit
description: Rédige des messages de commit Git au format Conventional Commits à partir des changements stagés. À utiliser quand l'utilisateur veut committer, demande un "message de commit", "commit propre", ou de respecter la convention commits (feat, fix, chore...).
---

# Conventional Commit

Génère un message de commit propre et normalisé à partir du diff stagé.

## Procédure
1. Lance `git status` et `git diff --staged` pour voir ce qui est réellement stagé.
   - Si rien n'est stagé, montre `git diff` et demande à l'utilisateur ce qu'il veut inclure (ne `git add` jamais sans accord).
2. Détermine le **type** dominant :
   - `feat` : nouvelle fonctionnalité — `fix` : correction de bug — `docs` : documentation
   - `style` : formatage sans impact logique — `refactor` : refonte sans changement de comportement
   - `perf` : performance — `test` : tests — `build` : build/déps — `ci` : CI — `chore` : maintenance
3. Détermine un **scope** optionnel (module/zone touchée), entre parenthèses.
4. Rédige le message :
   ```
   type(scope): résumé impératif en minuscule, < 72 caractères

   Corps optionnel : le quoi et le pourquoi, pas le comment.
   Une ligne par idée.

   BREAKING CHANGE: décris la rupture si applicable.
   ```
5. Propose le message à l'utilisateur. Ne commite qu'après validation, via :
   `git commit -m "..." -m "..."`

## Règles
- Anglais ou français selon la langue du projet (regarde l'historique `git log --oneline -10`).
- Un commit = une intention cohérente. Si le diff mélange plusieurs sujets, propose de découper.
- Termine les messages par la ligne de co-auteur si la consigne du dépôt l'exige.
