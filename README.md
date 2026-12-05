# BlocStudio

*[English version](README.en.md)*

**Programmer en blocs, en français (ou en anglais), pour fabriquer de vraies applications et des jeux Windows.**

Essayer BlocStudio en ligne : **https://ebarnabe.github.io/BlocStudio/**

Télécharger BlocStudio pour Windows : **[BlocStudio.exe, dernière version](https://github.com/eBarnabe/BlocStudio/releases/latest)**

BlocStudio mélange deux idées :
- **dessiner sa fenêtre** comme dans Visual Basic : on pose des boutons, des zones de texte, des images, des sprites… ;
- **écrire ce qu'elle fait avec des blocs** à emboîter, comme dans Scratch : « quand Bouton1 est cliqué », « faire sauter Héros »…

Le résultat s'exporte en **page web**, en **application Windows (.exe)** ou en **application Android (.apk)**, qu'on peut donner à quelqu'un d'autre.

![L'exemple « Plateformes » en train de tourner, par-dessus ses blocs](docs/capture.png)

## Démarrer

Rien à installer :

- **`BlocStudio.exe`** (Windows 10 et 11, [à télécharger ici](https://github.com/eBarnabe/BlocStudio/releases/latest)) : l'éditeur dans sa propre fenêtre. Ce seul fichier suffit : il contient tout l'éditeur et peut être copié ou donné tel quel.
- ou **`index.html`**, ouvert dans Edge ou Chrome.

Puis **📚 Exemples** pour ouvrir un programme tout fait, ou **📄 Nouveau** pour partir d'une fenêtre vide.

L'éditeur prend la langue de l'ordinateur ; le menu **🌐** passe du français à l'anglais. Un projet fait dans une langue marche dans l'autre.

Le projet en cours est gardé automatiquement. **💾 Enregistrer** le met dans un fichier `.bstudio`, que **📂 Ouvrir** relit.

## Ce qu'on peut faire

### Des fenêtres et 38 contrôles

| Thème | Contrôles |
|---|---|
| ✏️ Texte | Étiquette, Lien, Mot de passe, Zone de texte |
| 🔘 Boutons et choix | Bouton, Bouton radio, Calendrier, Case à cocher, Curseur, Interrupteur, Liste déroulante, Sélecteurs de couleur, de date, d'heure et de nombre, Zone de liste |
| 📊 Données | Arborescence, Barre de progression, Base de données, Graphique, Horloge, Tableau |
| 🖼️ Images et dessin | Forme, Image, Sprite (avec son éditeur de dessin en pixels), Zone de dessin |
| 🎬 Sons, vidéos et web | Caméra, Lecteur de codes (QR codes et codes-barres), Navigateur web, Son, Vidéo |
| 🧱 Mise en page | Barre d'état, Barre d'outils, Cadre, Menu contextuel, Onglets, Panneau défilant |
| ⚙️ Outils | Ouvrir / Enregistrer un fichier, Minuteur |

Un programme peut avoir **plusieurs fenêtres**, des **menus**, des fenêtres **redimensionnables** dont les contrôles suivent leur ancrage, et passer en **plein écran**.

### Plus de 200 blocs

- **Événements** : clics, touches, souris, manette, minuteurs, messages entre les scripts.
- **Mouvement et jeux** : avancer, rebondir, collisions au pixel près, **gravité et saut** avec sols et murs « solides », clones, costumes et animations, **fond qui défile**, score et vies.
- **Manette de jeu** : boutons et joysticks. La croix fait aussi les flèches du clavier, si bien que les jeux prévus pour le clavier se jouent à la manette.
- **Téléphone** : inclinaison (pour les jeux où l'on penche le téléphone) et vibration.
- **Sons** : sons et musiques 8 bits (avec un studio pour les composer), synthèse vocale, **micro**.
- **Données** : listes, **dictionnaires**, mémoire qui reste d'un lancement à l'autre, fichiers **CSV et Excel (.xlsx)** à ouvrir et à enregistrer.
- **Maths et texte** : hasard, nombres écrits à la française (« 1 234,50 », ou « 1,234.50 » en anglais), conversions d'unités, **dates**.
- **Internet et système** : météo (d'une ville, ou là où l'on se trouve), données d'un service web (JSON), transformées en listes ou en lignes de tableau d'un seul bloc ; notifications, presse-papiers, **position GPS**, **QR codes** à créer, et codes-barres à lire dans une image ou une photo (ou en direct avec le contrôle Lecteur de codes) ; une catégorie **Impression** (texte, contrôle ou fenêtre, sur papier ou en PDF).

Chaque bloc a une infobulle qui explique à quoi il sert. Le bouton **</> Voir le code** montre le JavaScript produit par les blocs.

### Pour trouver ses erreurs

Les modes **Lent** et **Pas à pas** éclairent chaque bloc au moment où il s'exécute, et **Variables** montre leurs valeurs. Une erreur est expliquée en français, et **🧩 Voir le bloc** désigne le bloc fautif.

### Importer et exporter des données

Un Tableau, une Base de données, une liste ou les suggestions d'une Zone de texte se remplissent avec un **fichier CSV ou Excel**, depuis leurs propriétés (**📥 Importer…**). Une fenêtre d'aperçu permet de choisir la feuille, les lignes et les colonnes à garder. Les données sont rangées dans le projet et partent avec les programmes exportés. Elles s'enregistrent aussi en Excel ou en CSV (**📤**).

Le Tableau reste fluide avec des dizaines de milliers de lignes, par exemple les 35 000 communes de France.

### 21 exemples

- **🌱 Pour débuter** : Bonjour, Fiche d'inscription, Quiz de calcul, Compte à rebours, Plusieurs fenêtres.
- **🗂️ Applications** : Liste de tâches, Carnet secret, Bloc-notes, Messagerie, Météo, Communes de France, Carnet d'adresses, Ma bibliothèque.
- **🎮 Jeux** : Balle qui rebondit, Attrape la pièce, Pluie de météorites, Chasse aux fantômes, Casse-briques, Plateformes.
- **🎨 Images, sons et caméra** : Mini-Paint, Photomaton.

Tous sont commentés avec des blocs « 💬 » qui expliquent comment ils marchent.

## Exporter

**📦 Exporter** propose :

- **Page web (.html)** : un seul fichier, qui s'ouvre dans n'importe quel navigateur.
- **Application Windows (.exe)** : un seul fichier, à double-cliquer. Il utilise WebView2, le moteur d'Edge présent sur Windows 10 et 11 : rien d'autre à installer. Le fonctionnement du lanceur est décrit dans [`lanceur/LISEZMOI.md`](lanceur/LISEZMOI.md).
- **Application Android (.apk)** : s'installe sur un téléphone ou une tablette (Android 7 et plus récent), avec son nom et son icône. BlocStudio la fabrique et la signe lui-même : rien à installer. Pensez à **sauvegarder la clé de signature** (menu Exporter) : sans elle, une nouvelle version ne s'installe plus par-dessus l'ancienne. Voir [`lanceur/android/LISEZMOI.md`](lanceur/android/LISEZMOI.md).

Pour un téléphone, cochez dans les propriétés de la fenêtre **📱 Programme pour téléphone** (la page web remplit l'écran, sans déformer la fenêtre) et **🎮 Manette tactile** (une croix et des boutons A, B à l'écran, qui font les flèches et Espace). L'application Android remplit toujours l'écran.

Un programme exporté garde la langue de l'éditeur.

## Organisation du code

| Fichier | Rôle |
|---|---|
| `index.html`, `css/style.css` | La page de l'éditeur |
| `js/app.js` | L'éditeur : concepteur de fenêtres, propriétés, fichiers, exécution, export |
| `js/blocks.js` | Les blocs (forme, infobulle, JavaScript produit) et la boîte à outils |
| `js/runtime.js` | Le moteur qui fait tourner les programmes, dans l'éditeur comme dans les exports |
| `js/exemples.js` | Les exemples de la galerie |
| `js/editeur-sprite.js`, `js/studio-musique.js`, `js/emojis.js` | L'éditeur de sprites, le studio de musique 8 bits, le choix d'émojis |
| `js/langues.js`, `js/langues/en.js` | Les langues : `T()`, le menu 🌐, et les traductions anglaises (chaque texte affiché passe par `T()`) |
| `lanceur/` | `BlocStudio.exe` et le lanceur des applications exportées (C#, WebView2) |
| `lanceur/android/`, `js/export-android.js` | Le lanceur des applications Android (Java) et l'export en .apk (signature comprise) |
| `lib/blockly/` | [Blockly](https://developers.google.com/blockly), la bibliothèque de blocs de Google |
| `tests/` | Les tests automatiques |

Il n'y a pas d'étape de construction : les fichiers sont utilisés tels quels. Seuls `BlocStudio.exe` et le lanceur se recompilent : si `lanceur/Lanceur.cs` ou `lanceur/Studio.cs` change, et avant de distribuer `BlocStudio.exe`, qui contient une copie des fichiers de l'éditeur (placé à côté de `index.html`, il utilise plutôt ceux du dossier) :

```
powershell -ExecutionPolicy Bypass -File lanceur\construire.ps1
```

Le compilateur C# utilisé fait partie de Windows. Le lanceur Android se reconstruit avec `lanceur\android\construire.ps1` (il faut alors un JDK et le SDK Android, voir [`lanceur/android/LISEZMOI.md`](lanceur/android/LISEZMOI.md)).

## Tests

```
powershell -ExecutionPolicy Bypass -File tests\verifier.ps1
```

Le script ouvre l'éditeur dans Chrome ou Edge, sans fenêtre, puis vérifie :
- le moteur (gravité, score, dates, dictionnaires, manette…) ;
- chaque exemple : il s'ouvre, ses blocs s'affichent et il s'exécute sans erreur ;
- chaque projet `.bstudio` posé dans `tests\` ;
- l'éditeur en anglais, un programme exporté en anglais, et chaque exemple en anglais.

Il répond « Tout est bon » (code de sortie 0) ou liste les échecs (code 1).

## Licence

BlocStudio est sous [licence MIT](LICENSE) : chacun peut l'utiliser, le modifier et le redistribuer librement, à condition de garder la mention de licence.

Les programmes que vous créez avec BlocStudio sont à vous. Une fois exportés, ils contiennent le moteur de BlocStudio (MIT) et, pour un .exe, les DLL WebView2 de Microsoft.

## Logiciels et services utilisés

- [Blockly](https://github.com/google/blockly) 11.2.1 : Google, licence Apache 2.0 (`lib/blockly/LICENSE`).
- Le kit [WebView2](https://developer.microsoft.com/microsoft-edge/webview2/) 1.0.2903.40 : Microsoft, licence de type BSD (`lanceur/sdk/LICENSE.txt`).
- [Open-Meteo](https://open-meteo.com) pour les blocs Météo : données sous licence CC BY 4.0.
- [geo.api.gouv.fr](https://geo.api.gouv.fr/decoupage-administratif) pour l'exemple Communes de France : données sous Licence Ouverte 2.0.

Le détail, avec ce que chacun apporte, est dans [LOGICIELS-TIERS.md](LOGICIELS-TIERS.md).
