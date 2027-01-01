# Jeux Gratuits

Site statique en français qui présente le jeu `Projet Scratch (1).html` et propose des emplacements pour des publicités.

## Structure

- `index.html` : page d’accueil responsive.
- `styles.css` : mise en forme du site.
- `Projet Scratch (1).html` : jeu existant, inchangé.

## Aperçu local

```bash
python3 -m http.server 8000 --bind 127.0.0.1
```

Ouvrir ensuite `http://127.0.0.1:8000`.

## Publication avec GitHub Pages

Après la fusion de la pull request sur `main` :

1. Ouvrir les paramètres du repository sur GitHub.
2. Aller dans **Pages**.
3. Choisir **Deploy from a branch**.
4. Sélectionner la branche `main` et le dossier `/ (root)`.
5. Enregistrer.

GitHub fournira l’adresse publique du site.

## Intégration des publicités

Les deux éléments `.ad-slot` de `index.html` sont des emplacements prêts à recevoir des annonces. Pour utiliser Google AdSense :

1. Créer un compte AdSense et obtenir un identifiant de publication.
2. Ajouter le code de la régie fourni par Google dans le `<head>` de `index.html`.
3. Remplacer chaque `.ad-slot` par le code d’une unité publicitaire AdSense, ou activer les annonces automatiques.
4. Ajouter le fichier `ads.txt` fourni par AdSense à la racine du repository si Google le demande.

Aucun identifiant publicitaire n’est inclus dans ce repository.
