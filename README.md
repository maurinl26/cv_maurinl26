# CV - Loïc Maurin

CV bilingue (FR/EN) avec génération automatique de PDF professionnels.

🌐 **Demo**: [https://username.github.io/cv](https://username.github.io/cv)

## 🚀 Démarrage rapide

### 1. Installation

```bash
# Installer les dépendances Ruby
bundle install

# Installer Node.js (pour la génération de PDF)
npm install
```

### 2. Lancer le site en local

```bash
./serve.sh
```

Visitez : http://localhost:4000

### 3. Générer les PDFs (FR + EN)

```bash
# Méthode 1: npm
npm run export

# Méthode 2: script bash
./export_pdfs.sh
```

Les PDFs générés:
- `CV_Loic_Maurin_FR.pdf`
- `CV_Loic_Maurin_EN.pdf`

## 📝 Modification du contenu

### Version française
Éditez `_data/cv_fr.yml`

### Version anglaise
Éditez `_data/cv_en.yml`

### Informations personnelles
Éditez `_config.yml`

### Photo de profil
Remplacez `img/profil.jpg`

## 🌍 Fonctionnalités bilingues

- ✅ Switch FR/EN instantané (boutons en haut à droite)
- ✅ 2 PDFs distincts générés automatiquement
- ✅ Lien de téléchargement dynamique selon la langue
- ✅ Déploiement automatique sur GitHub Pages

## 🚢 Déploiement GitHub Pages

1. Push sur GitHub
2. Activer GitHub Pages (Settings → Pages → Source: GitHub Actions)
3. Le site et les PDFs sont déployés automatiquement

Les PDFs seront accessibles à:
- `https://username.github.io/cv/CV_Loic_Maurin_FR.pdf`
- `https://username.github.io/cv/CV_Loic_Maurin_EN.pdf`

## 📂 Structure du projet

```
├── _config.yml              # Configuration & infos personnelles
├── _data/
│   ├── cv_fr.yml           # Contenu français
│   ├── cv_en.yml           # Contenu anglais
│   └── translations.yml    # Labels de l'interface
├── _layouts/
│   └── default.html        # Template + CSS
├── index.html              # Page principale
├── img/profil.jpg          # Photo de profil
├── serve.sh                # Lancer Jekyll
├── export_pdfs.sh          # Générer les PDFs
└── export_pdfs_both.js     # Script Node.js pour PDFs
```

## 🛠️ Commandes utiles

| Commande | Description |
|----------|-------------|
| `./serve.sh` | Démarrer le serveur local |
| `npm run export` | Générer les PDFs FR + EN |
| `bundle exec jekyll build` | Build statique |

## 🐛 Dépannage

**Jekyll ne démarre pas:**
```bash
bundle install
source ~/.zshrc
ruby --version  # Doit être >= 3.0
```

**Port 4000 occupé:**
```bash
lsof -ti:4000 | xargs kill
./serve.sh
```

**PDFs non générés:**
- Vérifier que Jekyll tourne : http://localhost:4000
- Vérifier que Node.js est installé : `node --version`
- Vérifier que Puppeteer est installé : `npm install`

## 📄 Optimisations PDF

Le PDF est optimisé pour tenir sur 2 pages A4:
- Espacement réduit
- Tailles de police ajustées
- En-têtes sur une seule ligne
- Marges optimisées (1.5cm)

## 🎨 Personnalisation

**Couleurs:**
Modifier les variables CSS dans `_layouts/default.html`
- Couleur principale: `#667eea`
- Couleur secondaire: `#764ba2`

**Layout:**
Modifier `_layouts/default.html` pour le HTML/CSS

## 📋 Prérequis

- Ruby >= 3.0
- Node.js >= 18.0
- Bundler
- npm

## 📜 Licence

Usage personnel uniquement.
