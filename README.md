# CV de Loïc Maurin - Site Jekyll

Site web CV généré avec Jekyll, hébergeable sur GitHub Pages.

## Prérequis

- Ruby >= 3.0 (actuellement configuré pour Ruby 4.0.0)
- Bundler

## Installation

Si vous n'avez pas encore configuré Ruby, suivez ces étapes :

```bash
# Ajouter Ruby Homebrew à votre PATH (à ajouter dans ~/.zshrc)
export PATH="/opt/homebrew/opt/ruby/bin:$PATH"
export PATH="/opt/homebrew/lib/ruby/gems/4.0.0/bin:$PATH"

# Recharger votre shell
source ~/.zshrc

# Installer les dépendances
bundle install
```

## Utilisation

### Option 1 : Utiliser le script (recommandé)

```bash
./serve.sh
```

### Option 2 : Commande manuelle

```bash
bundle exec jekyll serve
```

Le site sera accessible sur : http://localhost:4000

### Build statique

Pour générer les fichiers statiques sans lancer le serveur :

```bash
bundle exec jekyll build
```

Les fichiers générés seront dans le dossier `_site/`.

## Structure du projet

```
.
├── _config.yml           # Configuration Jekyll (nom, email, etc.)
├── _data/
│   └── cv.yml           # Contenu du CV (expériences, compétences, etc.)
├── _layouts/
│   └── default.html     # Template HTML avec styles
├── img/
│   └── profil.jpg       # Photo de profil
├── index.html           # Page principale
├── Gemfile              # Dépendances Ruby
└── serve.sh             # Script de lancement
```

## Modification du contenu

### Informations personnelles

Modifiez le fichier `_config.yml` :

```yaml
name: Votre Nom
title: Votre Titre
email: votre.email@example.com
phone: +33 ...
location: Votre Adresse
linkedin: linkedin.com/in/votre-profil
```

### Expériences, formations, compétences

Modifiez le fichier `_data/cv.yml`. Toutes les sections du CV sont dans ce fichier YAML.

### Photo de profil

Pour changer la photo de profil, remplacez le fichier `img/profil.jpg` par votre propre photo. Format recommandé : carré (1:1), minimum 300x300px, JPG ou PNG.

### Style et design

Modifiez le fichier `_layouts/default.html` pour personnaliser le CSS et la structure HTML.

## Déploiement

### GitHub Pages (avec génération automatique du PDF)

**Configuration :**

1. Poussez votre code sur GitHub
2. Activez GitHub Pages :
   - Settings → Pages
   - Source : **GitHub Actions**
3. Le workflow se déclenchera automatiquement

**Le workflow génère automatiquement :**
- ✅ Le site Jekyll
- ✅ Le PDF du CV
- ✅ Déploie le tout sur GitHub Pages

**Votre site sera accessible sur :**
```
https://votre-username.github.io/nom-du-repo
```

**Le PDF sera accessible sur :**
```
https://votre-username.github.io/nom-du-repo/CV_Loic_Maurin.pdf
```

Le bouton "📥 Télécharger PDF" du site pointera automatiquement vers ce fichier.

**Pour plus de détails :** Voir [.github/DEPLOYMENT.md](.github/DEPLOYMENT.md)

### Export PDF Professionnel

Le CV est optimisé pour tenir sur **2 pages A4** en version PDF. Deux méthodes d'export sont disponibles :

#### Méthode 1 : Export automatique avec Chrome (Recommandé)

**Simple et rapide** - Utilise Chrome Headless pour générer un PDF de qualité professionnelle.

```bash
./export_pdf.sh
```

Le PDF sera automatiquement généré et ouvert : `CV_Loic_Maurin.pdf`

**Prérequis :**
- Google Chrome installé dans `/Applications/`
- Jekyll server en cours d'exécution (le script peut le démarrer automatiquement)

#### Méthode 2 : Export avec Puppeteer (Contrôle total)

**Qualité maximale** - Utilise Node.js et Puppeteer pour un contrôle pixel-perfect.

```bash
# Installation (première fois)
npm install

# Export PDF
npm run export:pdf
```

**Prérequis :**
- Node.js >= 18.0.0
- `npm install` exécuté

#### Méthode 3 : Export manuel (Fallback)

Si vous ne pouvez pas utiliser les méthodes automatiques :

1. Ouvrez http://localhost:4000
2. Cliquez sur "📄 Télécharger PDF" ou Cmd+P / Ctrl+P
3. Paramètres :
   - Format : A4
   - Marges : 1.5cm
   - Arrière-plans graphiques : **Activé**

**Optimisations appliquées automatiquement en version PDF :**
- Format A4 avec marges de 1.5cm
- Police optimisée : 11pt base
- Photo de profil réduite (80x80px)
- Espacements compacts
- Headers d'expérience sur une ligne
- Ligne "Technologies:" masquée (gain d'espace)
- Sauts de page intelligents

## Troubleshooting

### Ruby version mismatch

Si vous voyez une erreur de version Ruby, assurez-vous que :
1. Le PATH est correctement configuré (voir section Installation)
2. Vous avez rechargé votre shell avec `source ~/.zshrc`

### Jekyll ne démarre pas

```bash
# Vérifier la version de Ruby
ruby --version  # Doit être >= 3.0

# Réinstaller les gems
bundle install

# Nettoyer le cache
rm -rf _site .jekyll-cache
bundle exec jekyll build
```

## Gems utilisées

- jekyll ~> 4.3
- jekyll-feed
- logger, csv, ostruct, base64 (compatibilité Ruby 4.0)
