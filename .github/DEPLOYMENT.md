# Déploiement GitHub Pages avec PDF

Ce repository utilise GitHub Actions pour générer automatiquement le CV en PDF lors du déploiement.

## Configuration GitHub Pages

### 1. Activer GitHub Pages

1. Allez dans **Settings** → **Pages**
2. Source : **GitHub Actions**
3. Cliquez sur **Save**

### 2. Workflow automatique

Le workflow `.github/workflows/deploy.yml` se déclenche automatiquement à chaque push sur `main` ou `master`.

**Le workflow :**
1. ✅ Build le site Jekyll
2. ✅ Génère le PDF avec Puppeteer
3. ✅ Copie le PDF dans `_site/`
4. ✅ Déploie sur GitHub Pages

### 3. Accès au PDF

Une fois déployé, le PDF sera accessible à :
```
https://votre-username.github.io/cv/CV_Loic_Maurin.pdf
```

Le bouton "📥 Télécharger PDF" sur le site pointera automatiquement vers ce fichier.

## Build local avec PDF

Pour tester localement :

```bash
# Démarrer Jekyll
./serve.sh

# Dans un autre terminal, générer le PDF
./export_pdf.sh

# Copier le PDF dans _site/
cp CV_Loic_Maurin.pdf _site/
```

Le PDF sera accessible sur : http://localhost:4000/CV_Loic_Maurin.pdf

## Troubleshooting

### Le workflow échoue

**Vérifier les logs :**
1. Actions tab → Dernier workflow
2. Cliquer sur le job en échec
3. Lire les logs

**Problèmes courants :**

- **Permissions manquantes** :
  - Settings → Actions → General
  - Workflow permissions : "Read and write permissions"

- **PDF non généré** :
  - Vérifier que Puppeteer peut se lancer
  - Le timeout peut être trop court (augmenter à 60000ms)

- **Jekyll build échoue** :
  - Vérifier `Gemfile` et dépendances
  - S'assurer que Ruby >= 3.0

### Le PDF n'est pas accessible

Vérifier que :
1. Le workflow s'est exécuté avec succès
2. Le fichier `_site/CV_Loic_Maurin.pdf` existe dans les artifacts
3. Le lien dans `index.html` pointe vers `CV_Loic_Maurin.pdf` (relatif)

## Personnalisation

### Changer le nom du PDF

1. Modifier `.github/workflows/deploy.yml` :
   ```yaml
   path: '_site/Votre_Nom.pdf'
   ```

2. Modifier `index.html` :
   ```html
   <a href="Votre_Nom.pdf" download="Votre_Nom.pdf">
   ```

### Modifier les paramètres PDF

Dans `.github/workflows/deploy.yml`, section "Generate PDF" :

```javascript
await page.pdf({
  path: '_site/CV_Loic_Maurin.pdf',
  format: 'A4',              // Format de page
  printBackground: true,      // Inclure arrière-plans
  margin: {                   // Marges
    top: '1.5cm',
    right: '1.5cm',
    bottom: '1.5cm',
    left: '1.5cm'
  }
});
```

## Déploiement manuel

Pour forcer un nouveau déploiement :

1. Actions tab
2. "Build and Deploy CV with PDF"
3. "Run workflow"
4. Sélectionner la branche
5. "Run workflow"

## Ressources

- [GitHub Pages Documentation](https://docs.github.com/pages)
- [GitHub Actions Documentation](https://docs.github.com/actions)
- [Puppeteer PDF Options](https://pptr.dev/api/puppeteer.pdfoptions)
