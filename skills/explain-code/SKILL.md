---
name: explain-code
description: Explique en détail un fichier, une fonction ou un extrait de code — flux d'exécution, rôle, complexité, cas limites et pièges. À utiliser quand l'utilisateur demande "explique ce code", "comment ça marche", "à quoi sert cette fonction", ou veut comprendre du code existant.
---

# Explain Code

Rend du code compréhensible pour quelqu'un qui le découvre.

## Procédure
1. Lis le code cible et son contexte immédiat (imports, appelants, types).
2. Structure l'explication :
   - **En une phrase** : ce que fait ce code et pourquoi il existe.
   - **Entrées / sorties** : paramètres, valeurs de retour, effets de bord.
   - **Déroulé pas à pas** : suis le flux logique, branche par branche, en langage clair.
   - **Dépendances** : ce dont le code a besoin pour fonctionner.
   - **Complexité** : temps/mémoire si non triviale (notation Big-O).
   - **Cas limites & pièges** : ce qui peut casser, conditions non gérées, hypothèses implicites.
3. Illustre avec un mini-exemple d'appel concret si utile.

## Règles
- Adapte le niveau de détail à la complexité du code et à la question posée.
- Cite les numéros de ligne / noms réels du code, ne paraphrase pas dans le vide.
- Signale les bugs ou code suspect repérés au passage, sans dévier de la demande.
