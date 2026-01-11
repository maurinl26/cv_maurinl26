# Quick Start Guide - CV Jekyll

## Installation rapide

```bash
# 1. Installer les dépendances Ruby
bundle install

# 2. Démarrer le serveur Jekyll
./serve.sh
```

Votre CV sera accessible sur : http://localhost:4000

## Export PDF professionnel

```bash
# Méthode automatique (recommandée)
./export_pdf.sh
```

Le PDF `CV_Loic_Maurin.pdf` sera généré automatiquement et ouvert.

## Modification du contenu

### Informations personnelles

Éditez `_config.yml` :

```yaml
name: Votre Nom
title: Votre Titre
email: votre@email.com
phone: +33 ...
location: Votre adresse
linkedin: linkedin.com/in/votre-profil
```

### Expériences, compétences, formation

Éditez `_data/cv.yml` - tout le contenu du CV est dans ce fichier.

### Photo de profil

Remplacez `img/profil.jpg` par votre photo (format carré, min 300x300px).

## Structure des fichiers

```
CV/
├── _config.yml          # Infos personnelles
├── _data/cv.yml         # Contenu du CV
├── _layouts/default.html # Template + CSS
├── img/profil.jpg       # Photo
├── serve.sh             # Lancer Jekyll
└── export_pdf.sh        # Générer le PDF
```

## Commandes principales

| Commande | Description |
|----------|-------------|
| `./serve.sh` | Démarrer le serveur local |
| `./export_pdf.sh` | Générer le PDF |
| `bundle exec jekyll build` | Build statique |

## Troubleshooting

**Erreur Ruby version**
```bash
source ~/.zshrc
ruby --version  # Doit être >= 3.0
```

**Port 4000 déjà utilisé**
```bash
lsof -ti:4000 | xargs kill
./serve.sh
```

**Export PDF échoue**
- Vérifier que Jekyll tourne : http://localhost:4000
- Vérifier que Chrome est installé

## Déploiement

**GitHub Pages**
```bash
git init
git add .
git commit -m "Initial commit"
git remote add origin https://github.com/username/cv.git
git push -u origin main
```

Activez GitHub Pages dans Settings → Pages.

Votre CV sera sur : `https://username.github.io/cv`
