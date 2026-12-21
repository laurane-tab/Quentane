# Ciné-club — l'app

« On regarde quoi ce soir ? » en vraie application, pour vous deux.
Le même code sert à trois choses : une **web app installable** (iPhone, Android, ordinateur),
et, si vous le souhaitez, une **app native iPhone et Android** construite avec Capacitor.

```
www/                  l'app (HTML/CSS/JS, aucun build nécessaire)
  index.html          l'interface (reprise de l'artefact)
  titles.json         la liste des films et séries (à modifier pour mettre à jour)
  config.js           vos réglages (synchronisation, URL de la liste)
  manifest.webmanifest, sw.js, icons/   ce qui la rend installable et utilisable hors ligne
supabase.sql          la table de synchronisation des « On l'a vu »
capacitor.config.json, package.json     pour les apps natives
resources/            icône 1024 px pour générer les icônes iOS/Android
```

## 1. Tester sur votre ordinateur (2 min)

Il faut Node.js (https://nodejs.org).

```
npx serve www -l 5173
```
Puis ouvrez http://localhost:5173. Tout fonctionne, sans synchronisation.

## 2. Synchroniser nos deux téléphones (10 min, gratuit)

1. Créez un compte et un projet sur https://supabase.com (offre gratuite).
2. SQL Editor > New query : collez le contenu de `supabase.sql`, puis Run.
3. Project Settings > API : copiez « Project URL » et la clé publique (« anon public » ou « publishable »).
   Jamais la clé « service_role » ou « secret ».
4. Mettez-les dans `www/config.js` (`supabaseUrl`, `supabaseAnonKey`).
5. Dans l'app, onglet « Vus », tapez votre code secret commun (16 caractères minimum),
   le même sur les deux téléphones. Il reste sur l'appareil : il n'est écrit nulle part dans le site,
   et la base ne montre rien à qui ne le connaît pas.

Les « On l'a vu » et le carnet (ajouts, notes, avis) sont alors partagés entre les deux téléphones.

## 3. Option A : web app installable (recommandé, gratuit, 10 min)

Mettez le dossier `www` en ligne, par exemple :
- **Netlify** : https://app.netlify.com/drop, glissez-déposez le dossier `www`. Vous obtenez une adresse https.
- ou **Vercel**, ou **GitHub Pages** (pratique pour la mise à jour hebdomadaire, voir §5).

Puis, sur chaque téléphone, ouvrez l'adresse :
- **iPhone** (Safari) : bouton Partager > « Sur l'écran d'accueil ».
- **Android** (Chrome) : bouton « Installer l'app » dans la page, ou menu ⋮ > « Installer l'application ».

L'app s'ouvre en plein écran avec son icône, sans barre de navigateur, et marche hors connexion
avec la dernière liste chargée.

## 4. Option B : vraie app native iPhone / Android (Capacitor)

```
npm install
npx cap add ios        # nécessite un Mac avec Xcode
npx cap add android    # nécessite Android Studio
npm run icons          # génère icônes et écran de démarrage depuis resources/
npx cap sync
npx cap open ios       # ou : npx cap open android
```
- **Android** : dans Android Studio, Build > Build APK, puis envoyez l'APK sur vos téléphones
  (autorisez l'installation d'applications inconnues). Gratuit.
- **iPhone** : dans Xcode, choisissez votre équipe (votre identifiant Apple) et lancez sur votre iPhone
  branché en USB. Avec un compte gratuit, l'app doit être réinstallée tous les 7 jours ;
  avec le programme Apple Developer (99 $ par an), vous pouvez l'envoyer à Quentin par TestFlight.
- Après chaque modification de `www/`, relancez `npx cap sync`.

## 5. Mettre la liste à jour

- **À la main** : modifiez `www/titles.json` (un objet par titre) et remettez l'app en ligne.
- **Sans republier** : hébergez `titles.json` sur GitHub (ou ailleurs) et mettez son URL brute
  dans `titlesUrl` de `config.js`. L'app recharge la liste à chaque ouverture, même la version native.

Champs d'un titre : `id` (unique), `ti` (titre), `or` (titre original), `p` (apple | hbo | netflix |
disney | prime), `t` (f film | s série), `y` (année), `f` (format), `l` (court | long | mini | saga),
`m` (thèmes : sf, action, rire, polar, drame, larmes), `pi` (pitch), `w` (« Parce qu'on a aimé »),
`r` (note IMDb), `g` (1 = Hidden Gem), `a` (1 = notre liste À voir), `n` (1 = nouveauté), `ad` (date d'ajout AAAA-MM-JJ).
