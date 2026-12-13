# 🎮 LARP-FALL v3.0 — VERSION PRÉCOMPILÉE FRANÇAISE

### ÉDITION AMD RDNA 1 / GPU ancien
**Cœur C++20 · MeshEmu · Optimisations graphiques · Launcher simplifié**

Une version précompilée et prête à utiliser de **LARP-FALL**, avec un objectif clair : rendre le projet plus facile à installer et à utiliser, notamment sur les cartes graphiques AMD anciennes qui ne disposent pas du support matériel des Mesh Shaders et du Ray Tracing DXR.

Cette distribution met particulièrement l'accent sur la stabilité, la compatibilité GPU et l'optimisation des performances.

---

## 🚀 UNE VERSION PRÉCOMPILÉE POUR SIMPLIFIER L'INSTALLATION

Le projet original **LARP-FALL** est développé par Fall3D2. Dans sa distribution d'origine, il peut être nécessaire de compiler soi-même le programme pour pouvoir l'utiliser.

J'ai donc préparé cette version précompilée afin de faciliter son installation et de permettre à davantage de personnes de profiter du projet sans devoir configurer un environnement de développement ni effectuer manuellement toute la compilation.

Vous pouvez ainsi utiliser directement les fichiers précompilés, sans avoir à reconstruire le projet vous-même.

---

## 👤 CRÉDITS ET PROJET ORIGINAL

Un grand merci à **Fall3D2**, créateur et développeur du projet original.

- **Projet original :** https://github.com/Fall3D2/Larp-Fall
- **Auteur original :** https://github.com/Fall3D2

Cette distribution est une version précompilée et adaptée du projet original. Le développement initial et le travail de Fall3D2 restent pleinement crédités.

---
## 💎 POURQUOI CETTE ÉDITION AMD RDNA 1 ?

Cette édition vise notamment les cartes graphiques qui ne disposent pas des fonctionnalités matérielles modernes nécessaires à certaines techniques graphiques.

Le prix actuel de la RAM encourage également à optimiser les configurations existantes plutôt que de devoir investir dans du nouveau matériel.

### Architectures ciblées

| Architecture | Cartes graphiques |
|---|---|
| AMD RDNA 1 | Radeon RX 5000, notamment RX 5700 XT |
| AMD Vega et Polaris | Anciennes générations GCN |
| NVIDIA Pascal | GeForce GTX 10-Series |

**Configuration de référence communiquée :**

- Carte graphique : AMD Radeon RX 5700 XT 8 Go
- Mémoire vive : 16 Go de RAM

L'objectif est de proposer une expérience plus stable et mieux optimisée sur ces configurations, sans dépendre des Mesh Shaders matériels ni du Ray Tracing DXR.

---

## 📊 PERFORMANCES ET STABILITÉ — RX 5700 XT

**Configuration de référence :** AMD Radeon RX 5700 XT 8 Go, 16 Go de RAM, résolution 1920 × 1080.

### Résultats communiqués

| Mesure | Résultat |
|---|---:|
| Stabilité en fonctionnement continu | 0 crash observé sur plus de 16 minutes |
| Ouverture du menu de pause et de la carte | Instantanée dans le test rapporté |
| FPS natifs en 1080p Balanced | 15,8 à 19,4 FPS |
| Pics de FPS natifs | Jusqu'à 25,4 FPS |
| FPS affichés avec FSR 3.1.6 Frame Generation 2× | 32 à 39 FPS |
| Pics avec Frame Generation | Plus de 50 FPS |
| Profil Maximum FPS en 936p avec Frame Generation | 40 à 50+ FPS |
| Scénario de stress à 9 285 draws | 10,2 à 15,7 FPS, sans erreur signalée |
| Temps CPU « preparing » | 3,1 à 4,9 ms |

---

## 🟢 UNE PRIORITÉ DONNÉE À LA STABILITÉ

L'un des objectifs majeurs de cette édition est de réduire les plantages, les blocages et les anomalies graphiques rencontrés sur les anciennes générations de GPU.

Les tests communiqués pour cette version font état de :

- Aucun crash observé pendant plus de 16 minutes de fonctionnement continu.
- Correction des problèmes de géométrie des arbres et de la végétation.
- Réduction des anomalies graphiques et des artefacts.
- Amélioration de la gestion des ressources graphiques.
- Réduction des temps de préparation CPU.
- Menus et carte beaucoup plus réactifs dans les scénarios testés.

Le résultat recherché : une expérience plus fluide, plus stable et plus agréable sur les GPU AMD anciens.

**Important :** les résultats dépendent de la configuration matérielle, des paramètres graphiques et des scènes affichées. Les FPS avec Frame Generation correspondent aux images générées et ne doivent pas être confondus avec les FPS natifs.

---

## 🏗️ OPTIMISATIONS TECHNIQUES DE LA VERSION 3.0

### 1. MeshEmu — correction des anomalies géométriques

Travail sur le système MeshEmu afin de réduire les problèmes de géométrie, notamment les arbres et la végétation qui pouvaient auparavant présenter des anomalies visuelles.

Les modifications communiquées comprennent :

- Désactivation par défaut de certains chemins d'exécution rapides.
- Nettoyage des arguments de dessin avant les opérations concernées.
- Amélioration de la gestion des commandes indirectes.

**Objectif :** préserver l'intégrité de la géométrie et éviter les anomalies graphiques.

### 2. Optimisations graphiques pour RDNA 1

Améliorations de la gestion de l'éclairage et des ressources graphiques :

- Ajustement adaptatif de l'éclairage.
- Amélioration de l'occlusion ambiante.
- Réduction du bruit visuel.
- Gestion du budget de streaming des textures.
- Amélioration de la netteté des textures et réduction du phénomène de pop-in.

### 3. Noyau natif C++20

Cette édition intègre un ensemble de modules natifs C++20 destinés à améliorer différentes parties du traitement.

Les modules communiqués couvrent notamment :

- Gestion AMD et politique VRAM.
- Optimisation du CPU et traitement SIMD AVX2.
- Gestion des barrières et copies Direct3D 12.
- Gestion des descripteurs.
- Traitement des textures et compression.
- Gestion mémoire et chargement.
- Traitement des shaders et des conteneurs DXIL.

**Validation communiquée :**

| Validation | Résultat |
|---|---:|
| Modules C++20 validés dans la suite de parité | 21 |
| Tests `cargo test --workspace` réussis | 638 |

### 4. Launcher simplifié

La distribution comprend un launcher destiné à faciliter l'utilisation du programme.

**Fonctionnalités annoncées :**

- Interface simplifiée.
- Profils graphiques prédéfinis.
- Profil Équilibré 1080p.
- Profil Maximum FPS 936p.
- Profil Haute Netteté 1080p.
- Activation rapide du FSR Frame Generation 2×.
- Détection et diagnostic de certains problèmes de fichiers.

---

## 📦💎 FICHIERS INDISPENSABLES AU FONCTIONNEMENT

Certains fichiers et dépendances indispensables au lancement du portage **LARP/CNF** sont distribués séparément dans une archive ZIP.

Vous devez impérativement télécharger cette archive et installer son contenu dans le dossier du projet.

### 📥 TÉLÉCHARGER LES FICHIERS INDISPENSABLES

**Archive séparée contenant les binaires et dépendances nécessaires au fonctionnement du projet.**

## CLIQUEZ ICI POUR TÉLÉCHARGER LES BINAIRES

[➡️![Télécharger les binaires sur GitHub](https://img.shields.io/badge/GitHub-T%C3%A9l%C3%A9charger%20les%20binaires-181717?style=for-the-badge&logo=github&logoColor=white)⬅️](https://github.com/oki2566025/LARP-FALL-v3.0-PRECOMPILES-AMD-RDNA1-RDNA2/releases/tag/larp%2Ccnf%2Cgta6%2Cgtavi%2Cgameport%2Cbinaries%2Cruntime%2Cdependencies%2Camd%2Cradeon%2Crdna1%2Crdna2%2Crx5000%2Crx6000%2Crx5700xt%2Cdirectx12%2Cdxil%2Cshaders%2Cgpucompatibility)

---

### 📂 COMMENT INSTALLER CES FICHIERS ?

1. Téléchargez l'archive ZIP.
2. Ouvrez l'archive.
3. Décompressez son contenu dans le dossier `Larp-Fall-main`, obtenu après extraction du projet.
4. Placez les fichiers directement dans ce dossier, au même endroit que `Larp-Fall-Launcher.ps1` et les autres fichiers principaux.
5. Acceptez la fusion des dossiers si Windows vous le demande.
6. Ne créez pas de sous-dossier supplémentaire.

**Important :** les fichiers doivent être placés directement dans le dossier extrait du projet.

---

## ⚡ INSTALLATION RAPIDE

1. Téléchargez le projet précompilé.
2. Extrayez l'archive dans un dossier de votre choix.
3. Téléchargez les fichiers indispensables avec le lien indiqué ci-dessus.
4. Décompressez ces fichiers dans le même dossier que `Larp-Fall-main`.
5. Lancez le fichier de démarrage fourni.
6. Sélectionnez votre fichier de jeu `game_scarlett_master.exe` lorsque le launcher vous le demande.
7. Choisissez votre profil graphique et démarrez.

**Aucune compilation manuelle n'est nécessaire** pour utiliser cette version précompilée.

---

## ⌨️ RACCOURCIS EN JEU

| Touche | Fonction |
|:---:|---|
| `F10` | Menu FSR / Frame Generation 2× |
| `F9` | Télémétrie FPS / VRAM |
| `F7` | Mode première personne |

---

## 🖼️ GALERIE — CAPTURES DE RÉFÉRENCE

Captures communiquées pour la configuration AMD RX 5700 XT en 1920 × 1080.

| Scène | Capture |
|---|---|
| Aéroport de Vice City | [📸 Voir la capture](https://github.com/Fall3D2/Larp-Fall/blob/main/docs/screenshots/v3_01_airport_arrivals_1080p.png) |
| Palmiers et circulation | [📸 Voir la capture](https://github.com/Fall3D2/Larp-Fall/blob/main/docs/screenshots/v3_02_airport_palms_traffic_1080p.png) |
| Test de charge à 9 285 draws | [📸 Voir la capture](https://github.com/Fall3D2/Larp-Fall/blob/main/docs/screenshots/v3_03_burnout_smoke_9285draws_1080p.png) |
| Intérieur et taxi | [📸 Voir la capture](https://github.com/Fall3D2/Larp-Fall/blob/main/docs/screenshots/v3_04_closeup_interior_taxi_1080p.png) |
| Géométrie des arbres | [📸 Voir la capture](https://github.com/Fall3D2/Larp-Fall/blob/main/docs/screenshots/v3_05_zero_exploded_trees_1080p.png) |
| Rue et éclairage HDR | [📸 Voir la capture](https://github.com/Fall3D2/Larp-Fall/blob/main/docs/screenshots/v3_06_vice_city_street_1080p.png) |

---

## ⚖️ INFORMATIONS LÉGALES

Ce dépôt ne contient pas les fichiers propriétaires ni les ressources originales d'un jeu.

L'utilisateur doit fournir ses propres fichiers de jeu, notamment `game_scarlett_master.exe`, obtenus légalement.

LARP-FALL est un projet indépendant et n'est ni affilié ni officiellement soutenu par les développeurs ou éditeurs du jeu concerné.

---

## ❤️ REMERCIEMENTS

Un grand merci à **Fall3D2** pour la création et le développement du projet original LARP-FALL.

Cette distribution précompilée a pour objectif de rendre son utilisation plus accessible, particulièrement pour les utilisateurs de cartes graphiques AMD anciennes qui souhaitent profiter d'une expérience optimisée sans devoir compiler eux-mêmes le programme.

Moins de configuration, moins de complications, et une installation simplifiée.

**Bon jeu à tous !**

---

### LICENCE

**GPL-3.0-or-later**

Projet original : https://github.com/Fall3D2/Larp-Fall

👌 Autres dépôts liés à ce projet

https://github.com/oki2566025/LARP-FALL-v3.0-PRECOMPILES-AMD-RDNA1-RDNA2

https://git.gtahub.st/oki25660/LARP-FALL-v3.0-PRECOMPILES-AMD-RDNA1-RDNA2.git