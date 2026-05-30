---
name: debug-error
description: Diagnostique une erreur, une exception ou une stacktrace et propose un correctif ciblé. À utiliser quand l'utilisateur colle un message d'erreur, une stacktrace, dit "ça plante", "ça marche pas", ou demande pourquoi son code échoue.
---

# Debug Error

Trouve la cause racine d'une erreur, pas juste le symptôme.

## Procédure
1. **Lis l'erreur en entier** : type d'exception, message, et surtout la **stacktrace** — repère la première ligne qui pointe vers le code du projet (pas les libs).
2. Ouvre le fichier/ligne incriminé et lis le contexte autour.
3. Forme une **hypothèse** sur la cause (null/undefined, mauvais type, index hors borne, async non attendu, config/env manquante, dépendance absente, casse de chemin...).
4. Vérifie l'hypothèse : relis le code, le flux d'appel, les valeurs d'entrée. Au besoin ajoute un log ciblé ou reproduis avec un cas minimal.
5. Propose le **correctif minimal** qui traite la cause racine, et explique pourquoi l'erreur survenait.
6. Vérifie qu'il n'y a pas le même bug ailleurs (motif récurrent).

## Règles
- Ne masque pas l'erreur (try/catch vide, `?.` partout) sans comprendre la cause.
- Distingue cause racine et symptôme ; corrige la racine.
- Si plusieurs causes possibles, ordonne-les par probabilité et dis comment les départager.
- Confirme par un test ou une réexécution quand c'est possible.
