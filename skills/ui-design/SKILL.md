---
name: ui-design
description: Conçoit et améliore des interfaces web modernes et soignées — hiérarchie visuelle, système de couleurs, typographie, échelle d'espacement, composants, accessibilité et responsive. À utiliser quand l'utilisateur veut "designer" une UI, rendre une page "plus jolie/moderne/pro", choisir des couleurs ou une typo, créer un design system, ou critiquer/améliorer le visuel d'une interface existante.
---

# UI Design

Produit des interfaces qui paraissent intentionnelles et professionnelles. Le défaut d'une UI faite "au jugé" est l'incohérence : espacements aléatoires, trop de couleurs, typographie molle. Ce skill impose un système.

## Démarche

1. **Cadrer** avant de styler : à quoi sert l'écran, qui l'utilise, sur quel support (mobile d'abord ?), quel ton (sobre B2B, ludique, éditorial...). Si une charte/logo existe déjà, l'extraire et s'y conformer.
2. **Poser le système** (tokens) AVANT d'écrire le moindre composant : couleurs, typo, espacement, rayons, ombres. Tout le reste s'y réfère.
3. **Construire** les composants à partir des tokens, jamais de valeurs magiques en dur.
4. **Auditer** à la fin avec la checklist plus bas.

## Le système (à définir en premier, idéalement en variables CSS)

### Espacement — une seule échelle
Utilise une échelle, pas des nombres au hasard. Base 4 px : `4, 8, 12, 16, 24, 32, 48, 64, 96`. Toute marge/padding sort de cette liste. C'est ce qui crée le rythme visuel.

### Couleurs — peu, mais cohérentes
- **1 couleur de marque/primaire** (actions, liens, focus) + ses variantes claire/foncée pour hover/active.
- **Une gamme de neutres** (gris) pour 90 % de l'UI : fonds, bordures, textes. C'est là que se joue le rendu "pro".
- **Sémantiques** : succès (vert), attention (ambre), erreur (rouge), info (bleu).
- Évite le noir pur `#000` sur blanc pur `#fff` : préfère un quasi-noir (`#111`/`#1a1a1a`) sur un blanc cassé. Moins agressif.
- Contraste : viser **WCAG AA** (≥ 4.5:1 pour le texte courant, ≥ 3:1 pour le grand texte/UI).

### Typographie
- **2 familles max** (souvent 1 suffit). Stacks système rapides par défaut : `system-ui, -apple-system, "Segoe UI", Roboto, sans-serif`. Pour du caractère : Inter, Geist, ou une serif (Source Serif, Lora) pour l'éditorial.
- **Échelle modulaire** plutôt que des tailles arbitraires : ex. `12, 14, 16, 20, 24, 32, 40, 56`. Le corps de texte à 16 px minimum.
- `line-height` : ~1.5 pour le corps, ~1.1–1.25 pour les titres. Limiter la largeur de lecture à **~60–75 caractères** (`max-width: 65ch`).
- Hiérarchie par **taille + graisse + couleur**, pas par tout à la fois.

### Profondeur & formes
- **Rayons** cohérents : un petit (4–6 px, inputs/boutons) et un grand (12–16 px, cartes/modales).
- **Ombres** subtiles et en gamme (sm/md/lg), douces et basses en opacité. Une ombre par niveau d'élévation, pas plus. L'excès d'ombre = amateur.

## Principes de mise en page

- **Hiérarchie** : l'œil doit savoir où regarder en premier. Un seul élément dominant par vue.
- **Espace blanc** : généreux. Le manque d'air est le défaut n°1. Grouper par proximité (loi de Gestalt).
- **Alignement** : tout s'aligne sur une grille. Préférer l'alignement à gauche pour le texte long.
- **Cohérence** : un même type d'élément se comporte et s'affiche pareil partout.
- **Mobile-first & responsive** : penser la petite largeur d'abord, puis enrichir. Cibles tactiles ≥ 44×44 px.
- **États** : ne jamais oublier hover, focus, actif, désactivé, chargement, vide et erreur. Un écran "vide" bien traité fait la différence.

## Accessibilité (non négociable)

- Focus **visible** (anneau de focus, ne jamais `outline: none` sans remplacement).
- HTML sémantique (`<button>`, `<nav>`, `<main>`, landmarks), `alt` sur les images, labels liés aux champs.
- Ne pas coder une info **uniquement** par la couleur (ajouter icône/texte).
- Respecter `prefers-reduced-motion` pour les animations.

## Animation

Discrète et utile. Transitions de 150–250 ms, easing `ease-out` pour les entrées. Animer `transform`/`opacity` (performant), pas `width`/`top`. L'animation guide l'attention, elle ne décore pas.

## Pièges fréquents à corriger

- Trop de couleurs / dégradés criards → réduire à la palette systématique.
- Espacements incohérents → tout ramener à l'échelle.
- Texte trop petit, trop gris (contraste faible), lignes trop longues.
- Bordures partout → souvent un fond légèrement teinté ou une ombre suffit.
- Tout centré → réserver le centrage aux blocs courts.
- Manque d'états (hover/focus/vide) → les ajouter systématiquement.

## Livrable

Selon la demande : soit un **design system** (tokens en variables CSS / config Tailwind), soit des **composants** stylés cohérents, soit une **revue critique** d'une UI existante avec corrections concrètes et priorisées. Toujours justifier les choix par les principes ci-dessus, et montrer le rendu (lancer/prévisualiser si possible) plutôt que de décrire dans le vide.
