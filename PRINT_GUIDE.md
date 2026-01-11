# Guide d'impression PDF - CV 2 pages

## Comment générer un PDF optimisé

### Étapes recommandées :

1. **Ouvrir le CV dans votre navigateur**
   ```
   http://localhost:4000
   ```

2. **Ouvrir la boîte de dialogue d'impression**
   - Mac : `Cmd + P`
   - Windows/Linux : `Ctrl + P`

3. **Configurer les paramètres d'impression**
   - **Destination** : Enregistrer au format PDF
   - **Format** : A4
   - **Orientation** : Portrait
   - **Marges** : Par défaut
   - **Échelle** : 100%
   - ⚠️ **IMPORTANT** : Cocher "Arrière-plans graphiques" / "Background graphics"
     (Nécessaire pour conserver le dégradé violet du header)

4. **Vérifier le rendu**
   - Le CV doit tenir sur exactement **2 pages**
   - La première page contient : Header, Résumé, Expériences (3-4 postes)
   - La seconde page contient : Expériences (suite), Formation, Compétences, Certifications, Langues, Centres d'intérêt, Réalisations

## Optimisations appliquées automatiquement

En version print, le CSS applique automatiquement :

### Réduction des espacements
- Marges de page : 1.5cm
- Padding des sections : 15px → 0
- Espacement entre articles : 25px → 12px
- Espacement entre lignes : réduit à 1.3

### Réduction des tailles de police
- Base : 16px → 11pt
- H1 : 2.5em → 1.8em
- H2 : 1.8em → 1.3em
- H3 : 1.3em → 1.1em
- Liste : 1em → 0.88em

### Optimisation du header
- Photo : 150px → 80px
- Padding header : 40px → 20px
- Contact font-size : 0.95em → 0.85em

### Optimisation du contenu
- Headers d'expérience : tout sur une seule ligne
- Ligne "Technologies:" : **masquée automatiquement** (gain ~5 lignes)
- Détails formation : police réduite

### Gestion des sauts de page
- Sections : `page-break-inside: avoid` (évite de couper les sections)
- Certifications, Langues, Intérêts, Réalisations : restent ensemble
- Expériences : peuvent être coupées entre les postes si nécessaire

## Troubleshooting

### Le CV fait plus de 2 pages

Si le CV dépasse 2 pages, vous pouvez :

1. **Dans `_data/cv.yml`** : Réduire le nombre de highlights par expérience
   - Garder 3-4 highlights par poste au lieu de 5
   - Fusionner certains highlights similaires

2. **Dans `_layouts/default.html`** : Réduire encore les marges
   ```css
   @page {
       margin: 1cm; /* au lieu de 1.5cm */
   }
   ```

3. **Supprimer une section moins importante**
   - Par exemple, masquer "Centres d'intérêt" en version print :
   ```css
   @media print {
       .interests {
           display: none;
       }
   }
   ```

### Le dégradé du header n'apparaît pas

Assurez-vous que l'option "Arrière-plans graphiques" est activée dans les paramètres d'impression.

### Les couleurs sont ternes

Certains navigateurs/OS réduisent les couleurs en impression. Pour Chrome/Edge :
- Dans les paramètres d'impression avancés
- Vérifier que "Print backgrounds" est activé

## Navigateurs testés

✅ Chrome/Chromium (recommandé)
✅ Firefox
✅ Safari
⚠️ Edge (peut nécessiter activation manuelle des arrière-plans)

## Résultat attendu

- **Page 1** : ~55-60% du contenu
- **Page 2** : ~40-45% du contenu
- **Total** : Exactement 2 pages A4
- **Taille du PDF** : ~150-300 KB (selon qualité de la photo)
