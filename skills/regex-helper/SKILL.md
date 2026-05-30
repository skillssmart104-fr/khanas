---
name: regex-helper
description: Construit, explique, teste et corrige des expressions régulières. À utiliser quand l'utilisateur veut une regex, doit matcher/extraire/remplacer un motif de texte, ne comprend pas une regex existante, ou sa regex ne fonctionne pas.
---

# Regex Helper

Fournit des regex correctes, expliquées et testées contre des exemples concrets.

## Procédure
1. Clarifie le besoin : quel **flavor** (PCRE, JavaScript, Python `re`, Go, grep/ripgrep) — la syntaxe diffère (lookbehind, named groups, `\d` unicode...).
2. Demande ou déduis des **exemples** : chaînes qui doivent matcher ET qui ne doivent PAS matcher.
3. Construis la regex de façon incrémentale.
4. **Explique-la token par token** (ancres, classes, quantifieurs, groupes, flags).
5. Teste mentalement (ou via un script court) contre tous les exemples positifs et négatifs.
6. Donne la version avec flags (`/.../gi`) et, si pertinent, une variante commentée `(?x)` verbeuse.

## Règles
- Préfère des classes explicites et des groupes nommés à des regex cryptiques.
- Évite le catastrophic backtracking (quantifieurs imbriqués `(a+)+`) ; propose une alternative linéaire.
- Échappe correctement les métacaractères ; précise si l'entrée est multi-ligne.
- Pour de l'extraction simple et fiable, mentionne quand un parseur dédié vaut mieux qu'une regex (HTML, JSON...).
