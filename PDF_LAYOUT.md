# Optimisations de mise en page PDF

## Design du header

### Version écran
- Header avec dégradé violet/bleu
- Photo circulaire 150px
- Layout horizontal

### Version PDF (optimisé)
- **Header épuré** : Fond blanc avec bordure bleue en bas
- **Photo à gauche** : 100px, bordure bleue, pas d'ombre
- **Couleurs** :
  - Nom (H1) : Bleu (#667eea), 1.6em
  - Titre : Gris foncé (#555), 0.95em
  - Contact : Gris (#555), 0.8em

## Encart de présentation

### Style appliqué
- Fond gris clair (#f8f9fa)
- Bordure gauche bleue (4px)
- Padding : 10px 12px
- Police : 0.9em
- `page-break-after: avoid` : empêche le saut de page après

### Avantages
- ✅ Se distingue visuellement
- ✅ Pas de saut de page après l'introduction
- ✅ Compact mais lisible
- ✅ Cohérent avec le design global

## Hiérarchie typographique

### Titres de section (H2)
- Taille : 1.25em
- Couleur : Bleu (#667eea)
- Bordure inférieure : 2px bleue
- Marges : 12px haut, 6px bas
- `page-break-after: avoid`

### Titres d'expérience (H3)
- Taille : 1.05em
- Inline avec company et dates
- Couleur : Noir (#333)

### Sous-titres compétences (H4)
- Taille : 0.9em
- Couleur : Bleu (#667eea)
- Font-weight : 600

## Optimisations d'espacement

### Sections
- Padding : 8px vertical, 0 horizontal
- Margin-bottom : 6px
- `page-break-inside: avoid`

### Articles (expériences, formations)
- Margin-bottom : 10px
- `page-break-inside: avoid`

### Listes
- Margin-left : 16px
- Margin-top/bottom : 4px
- Items : 0.85em, line-height 1.3
- Espacement items : 1px

### Job header
- Tout sur une ligne (inline)
- Espacement : 8px entre éléments
- Tailles :
  - Titre : 1.05em
  - Company : 0.88em (gris #666)
  - Dates : 0.82em (gris clair #888)

## Compétences techniques

### Grid
- Gap : 6px
- Background : Gris clair (#f8f9fa)
- Bordure gauche : 3px bleue
- Padding : 6px 10px
- Police : 0.82em

## Sections compactes

### Certifications, Langues, Intérêts, Réalisations
- `page-break-inside: avoid`
- Margin réduit : 4px
- Police : 0.85em
- Line-height : 1.3

## Astuces anti-saut de page

1. **Summary + Experience** :
   ```css
   .summary { page-break-after: avoid; }
   .summary + .experience h2 { margin-top: 8px; }
   ```

2. **Headers de section** :
   ```css
   h2 { page-break-after: avoid; }
   ```

3. **Articles individuels** :
   ```css
   article { page-break-inside: avoid; }
   ```

4. **Job headers** :
   ```css
   .job-header { page-break-after: avoid; }
   ```

## Économies d'espace

### Techniques appliquées

1. **Ligne "Technologies" masquée** (-5 lignes par expérience)
   ```css
   .experience ul li:last-child { display: none; }
   ```

2. **Marges réduites** partout (-30% d'espace)

3. **Tailles de police optimisées** (-10% en moyenne)

4. **Headers inline** (expériences sur 1 ligne au lieu de 3)

5. **Line-height réduit** (1.4 → 1.3 pour listes)

## Résultat

### Avant optimisation
- 3+ pages
- Grands espaces blancs
- Header encombrant
- Sauts de page intempestifs

### Après optimisation
- **2 pages exactement**
- Espacement équilibré
- Header propre et pro
- Flux de lecture continu
- Design épuré mais élégant

## Maintenance

Pour ajuster si le contenu change :

### Si > 2 pages
1. Réduire marges à 1cm : `@page { margin: 1cm; }`
2. Réduire font-size body : `font-size: 10.5pt;`
3. Masquer section "Centres d'intérêt" en print

### Si < 2 pages
1. Augmenter marges : `@page { margin: 2cm; }`
2. Augmenter espacements sections : `margin-bottom: 10px;`
3. Afficher ligne "Technologies" : retirer le `display: none`

## Compatibilité

✅ Chrome/Chromium (recommandé)
✅ Firefox
✅ Safari
✅ Puppeteer (GitHub Actions)
⚠️ Edge (nécessite activation backgrounds)
