# Configuration Bilingue (FR/EN)

Le CV est maintenant disponible en français et en anglais avec changement de langue dynamique.

## Fonctionnalités

- ✅ Changement de langue instantané (FR ↔ EN) via boutons en haut à droite
- ✅ Génération automatique de 2 PDFs distincts (FR et EN)
- ✅ Lien de téléchargement dynamique selon la langue active
- ✅ Déploiement GitHub Actions avec les deux PDFs

## Structure des fichiers

```
_data/
├── cv_fr.yml          # Contenu français
├── cv_en.yml          # Contenu anglais
└── translations.yml   # Traductions des labels UI

_config.yml            # Configuration avec titres bilingues

index.html             # Page principale avec JavaScript pour le switch
```

## Modification du contenu

### Version française
Éditez `_data/cv_fr.yml` avec votre contenu en français.

### Version anglaise
Éditez `_data/cv_en.yml` avec votre contenu en anglais.

### Labels de l'interface
Éditez `_data/translations.yml` pour modifier les traductions des titres de sections.

## Génération des PDFs

### Méthode 1: Script Node.js (recommandé)
```bash
# Générer les deux PDFs (FR + EN)
npm run export:both

# ou directement
node export_pdfs_both.js
```

### Méthode 2: Script Bash
```bash
./export_pdfs.sh
```

### Méthode 3: Script Python/Chrome (legacy)
```bash
./export_pdf.sh  # Génère uniquement le PDF français
```

## PDFs générés

Après génération, vous obtiendrez:
- `CV_Loic_Maurin_FR.pdf` - Version française
- `CV_Loic_Maurin_EN.pdf` - Version anglaise

Les PDFs sont automatiquement copiés dans `_site/` pour le déploiement.

## Fonctionnement du switch de langue

Le changement de langue se fait côté client via JavaScript:

1. L'utilisateur clique sur 🇫🇷 FR ou 🇬🇧 EN
2. La fonction `switchLanguage(lang)` est appelée
3. Toutes les sections sont mises à jour dynamiquement
4. Le lien de téléchargement PDF change automatiquement

## GitHub Actions

Le workflow `.github/workflows/deploy.yml` génère automatiquement les deux PDFs lors du déploiement:

1. Build Jekyll
2. Génère `CV_Loic_Maurin_FR.pdf`
3. Génère `CV_Loic_Maurin_EN.pdf` (avec switch de langue)
4. Déploie sur GitHub Pages

## URLs des PDFs en production

Une fois déployé sur GitHub Pages:
- PDF français: `https://username.github.io/cv/CV_Loic_Maurin_FR.pdf`
- PDF anglais: `https://username.github.io/cv/CV_Loic_Maurin_EN.pdf`

## Test local

```bash
# 1. Démarrer Jekyll
./serve.sh

# 2. Dans un autre terminal, générer les PDFs
npm run export:both

# 3. Visiter http://localhost:4000
# 4. Tester le switch FR/EN
# 5. Vérifier les liens de téléchargement
```

## Dépannage

**Les PDFs ne se génèrent pas correctement:**
- Vérifier que Jekyll est bien démarré (`./serve.sh`)
- Vérifier que Puppeteer est installé (`npm install`)
- Attendre 2-3 secondes après le démarrage de Jekyll

**Le switch de langue ne fonctionne pas:**
- Ouvrir la console navigateur (F12)
- Vérifier qu'il n'y a pas d'erreur JavaScript
- Vérifier que les fichiers `cv_fr.yml` et `cv_en.yml` sont valides (YAML correct)

**Le PDF anglais contient du français:**
- Le switch prend 2 secondes pour s'effectuer
- Vérifier que le script attend bien ce délai (`setTimeout(2000)`)
