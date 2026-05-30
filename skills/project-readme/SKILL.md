---
name: project-readme
description: Génère ou améliore un README.md professionnel et complet pour un projet. À utiliser quand l'utilisateur demande un "README", une documentation d'accueil du dépôt, ou veut documenter comment installer/lancer son projet.
---

# Project README

Crée un README.md clair, qui donne envie et permet à un nouveau venu de démarrer en 5 minutes.

## Procédure
1. Inspecte le projet pour déduire les faits (ne pas inventer) :
   - Fichiers manifestes : `package.json`, `pyproject.toml`, `requirements.txt`, `go.mod`, `Cargo.toml`, `composer.json`...
   - Scripts de lancement, Dockerfile, variables d'environnement (`.env.example`).
   - Structure des dossiers, langage principal, licence existante.
2. Rédige le README avec ces sections (adapte/supprime selon pertinence) :
   - **Titre + une phrase** décrivant ce que fait le projet.
   - **Badges** (optionnel) : build, version, licence.
   - **Fonctionnalités** : liste à puces concise.
   - **Prérequis** : versions de runtime, outils.
   - **Installation** : commandes exactes, copiables.
   - **Configuration** : variables d'environnement (tableau nom / description / défaut).
   - **Utilisation** : exemples de commandes / appels.
   - **Structure du projet** : arborescence commentée des dossiers clés.
   - **Tests** : comment lancer les tests.
   - **Contribution** et **Licence**.
3. Utilise des blocs de code avec le bon langage, des liens relatifs valides.

## Règles
- Tout ce qui est écrit doit être vrai et vérifié dans le code. Marque `TODO` ce qui est inconnu plutôt que d'inventer.
- Ton concis et professionnel. Pas de remplissage marketing.
