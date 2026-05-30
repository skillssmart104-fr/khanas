---
name: unit-tests
description: Génère des tests unitaires pertinents pour du code existant. À utiliser quand l'utilisateur demande d'écrire des tests, d'augmenter la couverture, de tester une fonction/module, ou parle de tests unitaires.
---

# Unit Tests

Écrit des tests utiles qui vérifient le comportement, pas juste la couverture.

## Procédure
1. Identifie le **framework de test** déjà utilisé (jest, vitest, pytest, JUnit, go test...). S'il n'y en a pas, propose-en un adapté avant d'écrire.
2. Lis le code à tester : signature, entrées/sorties, branches, dépendances externes.
3. Pour chaque unité, couvre :
   - Le **cas nominal** (happy path).
   - Les **cas limites** : vide, null/undefined, 0, valeurs négatives, grandes valeurs, unicode.
   - Les **erreurs attendues** : exceptions, validations.
4. **Mocke** les dépendances externes (réseau, DB, horloge, aléatoire) ; les tests doivent être déterministes et rapides.
5. Respecte les conventions du projet (emplacement `__tests__/`, `*.test.ts`, `test_*.py`...).
6. Lance la suite de tests et corrige jusqu'au vert.

## Règles
- Un test = une assertion claire d'un comportement. Nomme les tests par ce qu'ils vérifient.
- Ne teste pas l'implémentation interne au point de casser au moindre refactor.
- Ne modifie pas le code testé sauf bug évident — dans ce cas, signale-le.
