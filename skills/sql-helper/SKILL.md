---
name: sql-helper
description: Écrit, explique et optimise des requêtes SQL. À utiliser quand l'utilisateur a besoin d'une requête SQL, veut joindre/agréger des tables, comprendre une requête, ou accélérer une requête lente.
---

# SQL Helper

Produit du SQL correct, lisible et performant, adapté au moteur visé.

## Procédure
1. Identifie le **moteur** (PostgreSQL, MySQL/MariaDB, SQLite, SQL Server, Oracle) — la syntaxe et les fonctions diffèrent (LIMIT vs TOP, `||` vs CONCAT, fenêtrage...).
2. Récupère ou demande le **schéma** : tables, colonnes, types, clés, index.
3. Écris la requête :
   - `SELECT` explicite (jamais `SELECT *` en production).
   - Jointures correctes (INNER vs LEFT) avec conditions de jointure claires.
   - Agrégations avec `GROUP BY` exhaustif, `HAVING` pour filtrer les agrégats.
   - Fonctions de fenêtrage (`ROW_NUMBER()`, `SUM() OVER`) quand pertinent.
4. **Pour l'optimisation** : lis le plan (`EXPLAIN [ANALYZE]`), repère les scans complets, propose les bons index, réécris les sous-requêtes corrélées en jointures/CTE.

## Règles
- Requêtes paramétrées, jamais de concaténation de valeurs utilisateur (injection SQL).
- Indente et alias-e pour la lisibilité.
- Pour toute requête de modification (`UPDATE`/`DELETE`), montre d'abord un `SELECT` équivalent et rappelle la transaction/le WHERE.
