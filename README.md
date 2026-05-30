# khanas — Collection de skills pour Claude Code

Une collection de **skills** (capacités) prêtes à l'emploi pour [Claude Code](https://claude.com/claude-code).
Chaque skill est un dossier contenant un `SKILL.md` que Claude Code charge automatiquement et
déclenche tout seul quand le contexte de ta demande correspond à sa description.

## Skills inclus

| Skill | Quand il se déclenche |
|---|---|
| **conventional-commit** | Rédiger un message de commit propre (Conventional Commits) |
| **project-readme** | Générer un README professionnel pour un projet |
| **smart-gitignore** | Créer un `.gitignore` adapté aux technos détectées |
| **dockerize** | Générer Dockerfile, `.dockerignore`, docker-compose |
| **unit-tests** | Écrire des tests unitaires pour du code existant |
| **explain-code** | Expliquer en détail un fichier ou une fonction |
| **changelog** | Maintenir un `CHANGELOG.md` depuis l'historique git |
| **regex-helper** | Construire, expliquer et tester des regex |
| **sql-helper** | Écrire, expliquer et optimiser des requêtes SQL |
| **api-docs** | Documenter une API HTTP / générer une spec OpenAPI |
| **env-bootstrap** | Détecter le projet, installer les deps et le lancer |
| **pr-description** | Rédiger une description de Pull Request depuis le diff |
| **debug-error** | Diagnostiquer une erreur / stacktrace |
| **dependency-audit** | Auditer les dépendances (vulnérabilités, obsolètes) |
| **ui-design** | Concevoir/améliorer une UI moderne (couleurs, typo, espacement, a11y) |

## Installation

### Globale (tous tes projets)
Copie les skills dans ton dossier personnel Claude Code :

**Linux / macOS / Git Bash :**
```bash
mkdir -p ~/.claude/skills
cp -r skills/* ~/.claude/skills/
```

**Windows (PowerShell) :**
```powershell
New-Item -ItemType Directory -Force "$env:USERPROFILE\.claude\skills"
Copy-Item -Recurse -Force .\skills\* "$env:USERPROFILE\.claude\skills\"
```

Ou utilise le script fourni :
```bash
bash install.sh
```

### Par projet
Copie seulement les skills voulus dans le dossier `.claude/skills/` du projet concerné.

## Utilisation

Tu n'as rien à faire de spécial : formule ta demande normalement
(« fais-moi un message de commit », « explique ce code », « dockerise ce projet »…)
et Claude Code déclenche le skill correspondant automatiquement.

## Structure

```
khanas/
├── README.md
├── install.sh
└── skills/
    ├── conventional-commit/SKILL.md
    ├── project-readme/SKILL.md
    └── ... (un dossier par skill)
```

## Licence

MIT
