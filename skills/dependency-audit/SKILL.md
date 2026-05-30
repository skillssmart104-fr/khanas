---
name: dependency-audit
description: Audite les dépendances d'un projet — vulnérabilités connues, paquets obsolètes, versions à mettre à jour. À utiliser quand l'utilisateur veut vérifier la sécurité de ses dépendances, mettre à jour ses paquets, ou parle de CVE/vulnérabilités/versions obsolètes.
---

# Dependency Audit

Évalue la santé et la sécurité des dépendances, et propose un plan de mise à jour sûr.

## Procédure
1. Identifie le gestionnaire et lance l'audit natif :
   - Node : `npm audit` / `pnpm audit` / `yarn audit` et `npm outdated`.
   - Python : `pip list --outdated` (+ `pip-audit` si dispo).
   - Autres : `cargo audit`, `go list -m -u all`, `composer audit`...
2. Classe les findings :
   - **Vulnérabilités** par sévérité (critique → faible) avec le CVE/avis et la version corrigée.
   - **Obsolètes** : écart entre version installée et dernière (distingue patch / minor / major).
3. Propose un **plan de montée de version** :
   - Patch/minor sûrs d'abord, groupés.
   - Major séparément, en notant les breaking changes (regarde le changelog/notes de release).
4. Applique les mises à jour demandées, puis **lance la build + les tests** pour vérifier la non-régression.

## Règles
- Ne fais pas de `update --force` aveugle ; chaque major mérite vérification.
- Respecte le lockfile et regénère-le proprement.
- Signale les dépendances non maintenues ou les doublons, mais ne supprime rien sans accord.
