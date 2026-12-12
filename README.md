# LARP-FALL v3.0 — VERSION PRÉCOMPILÉE FRANÇAISE

### ÉDITION AMD RDNA 1 / GPU ANCIEN
**Cœur natif C++20 • MeshEmu • Optimisations GPU • FSR 3.1.6 Frame Generation**

---

## L'ÉDITION AMD DE RÉFÉRENCE

Cette édition de LARP-FALL a été conçue avec une ambition particulière : proposer une expérience graphique optimisée, stable et accessible sur les cartes graphiques AMD anciennes, notamment celles qui ne disposent pas du support matériel des Mesh Shaders et du Ray Tracing DXR.

LARP-FALL v3.0 représente une distribution précompilée, adaptée et enrichie du projet original de Fall3D2.

**Son objectif : tirer le meilleur parti du matériel existant, sans imposer une configuration de développement complexe ni une compilation manuelle.**

Une attention particulière a été portée aux architectures AMD, avec notamment la Radeon RX 5000 et RDNA 1.

---

## UNE VERSION CONÇUE POUR LES GPU AMD

Cette édition met l'accent sur les architectures graphiques qui peuvent rencontrer des limitations avec les techniques de rendu modernes.

| Architecture | Cartes graphiques concernées |
|---|---|
| AMD RDNA 1 | Radeon RX 5000 |
| AMD Vega | Radeon Vega |
| AMD Polaris | Radeon RX 400 / RX 500 |
| NVIDIA Pascal | GeForce GTX 10-Series |

L'objectif est de proposer une alternative optimisée pour ces générations, avec une gestion adaptée des ressources graphiques et des chemins d'exécution.

**Configuration de référence :**
- AMD Radeon RX 5700 XT — 8 Go VRAM
- 16 Go de RAM
- Résolution 1920 × 1080

---

## 🚀 UNE DISTRIBUTION ENTIÈREMENT PRÉCOMPILÉE

Le projet original LARP-FALL peut nécessiter une configuration de développement et une compilation manuelle.

Cette édition simplifie considérablement cette étape.

- Programme précompilé.
- Installation simplifiée.
- Launcher intégré.
- Profils graphiques prédéfinis.
- Configuration accessible.
- Aucun environnement de développement nécessaire pour utiliser la distribution.

L'objectif est simple : extraire, configurer et lancer.

---

## 📊 PERFORMANCES — AMD RX 5700 XT

Les résultats communiqués pour cette configuration constituent les mesures de référence de cette édition.

| Scénario | Résultat rapporté |
|---|---:|
| 1080p Balanced — FPS natifs | 15,8 à 19,4 FPS |
| Pics de performances natifs | Jusqu'à 25,4 FPS |
| FSR Frame Generation 2× | 32 à 39 FPS affichés |
| Pics avec Frame Generation | Plus de 50 FPS |
| Maximum FPS — 936p + FG | 40 à 50+ FPS |
| Stress test — 9 285 draws | 10,2 à 15,7 FPS |
| CPU Preparing | 3,1 à 4,9 ms |
| Fonctionnement continu testé | Plus de 16 minutes sans crash observé |

**Configuration :** RX 5700 XT 8 Go, 16 Go RAM, 1920 × 1080.

Les FPS avec Frame Generation correspondent aux images affichées, et non aux performances natives du GPU. Les résultats peuvent varier selon les scènes, les paramètres et la configuration.

---

## 🟢 STABILITÉ ET FIABILITÉ

La stabilité constitue l'un des axes majeurs du développement de cette édition.

Les améliorations communiquées comprennent :

- Correction des anomalies géométriques des arbres et de la végétation.
- Réduction des artefacts graphiques.
- Amélioration de la gestion des ressources GPU.
- Optimisation des commandes de dessin.
- Amélioration de la gestion mémoire.
- Réduction des temps de préparation CPU.
- Amélioration de la réactivité des menus et de la carte.

L'objectif est de privilégier une expérience cohérente et stable, particulièrement sur les Ancien GPU .

---

## 🏗️ ARCHITECTURE TECHNIQUE — VERSION 3.0

### 1. MeshEmu — Gestion de la géométrie

Travail sur le système MeshEmu pour améliorer la compatibilité avec les configurations ne disposant pas du support matériel des Mesh Shaders.

Modifications communiquées :

- Désactivation par défaut de certains chemins rapides.
- Nettoyage des arguments de dessin.
- Amélioration des commandes indirectes.
- Correction des problèmes de géométrie.
- Meilleure cohérence du rendu de la végétation.

### 2. Optimisations AMD RDNA 1

Améliorations orientées vers les générations AMD précédentes :

- Ajustement adaptatif de l'éclairage.
- Amélioration de l'occlusion ambiante.
- Réduction du bruit visuel.
- Gestion du budget de streaming des textures.
- Amélioration de la netteté.
- Réduction du phénomène de pop-in.

### 3. Cœur natif C++20

Cette édition intègre des modules natifs C++20 destinés à améliorer plusieurs composants du traitement graphique et système.

Domaines concernés :

- Gestion AMD et politique VRAM.
- Optimisation CPU.
- Traitement SIMD AVX2.
- Barrières et copies Direct3D 12.
- Gestion des descripteurs.
- Traitement des textures et compression.
- Gestion mémoire et chargement.
- Traitement des shaders.
- Conteneurs DXIL.

**Validation communiquée :**

| Vérification | Résultat |
|---|---:|
| Modules C++20 validés | 21 |
| Tests `cargo test --workspace` réussis | 638 |

### 4. Launcher simplifié

La distribution comprend un launcher permettant de configurer rapidement l'expérience.

Fonctionnalités :

- Interface simplifiée.
- Profils graphiques prédéfinis.
- Détection et diagnostic de certains problèmes de fichiers.
- Sélection de l'exécutable du jeu.
- Configuration du FSR Frame Generation.

**Profils disponibles :**

| Profil | Résolution |
|---|---|
| Balanced | 1080p |
| Maximum FPS | 936p |
| Haute Netteté | 1080p |

---

## 📦 FICHIERS INDISPENSABLES AU FONCTIONNEMENT

**IMPORTANT : les fichiers précompilés ne suffisent pas à eux seuls.**

Certains fichiers et dépendances indispensables au lancement du portage LARP/CNF sont distribués séparément dans une archive ZIP.

### Téléchargement des fichiers indispensables

**[TÉLÉCHARGER LES FICHIERS INDISPENSABLES SUR GITHUB](#)**

*Remplacer ce lien par l'adresse réelle de l'archive.*

### Installation

1. Téléchargez l'archive ZIP.
2. Ouvrez-la.
3. Extrayez son contenu dans le dossier `Larp-Fall-main`.
4. Placez les fichiers directement dans ce dossier.
5. Acceptez la fusion des dossiers si Windows le demande.
6. Ne créez pas de sous-dossier supplémentaire.

Les fichiers doivent se trouver au même niveau que les fichiers principaux du projet.

---

## ⚡ INSTALLATION RAPIDE

L'installation a été pensée pour être aussi simple que possible.

1. Téléchargez la distribution précompilée.
2. Extrayez l'archive.
3. Téléchargez les fichiers indispensables.
4. Extrayez-les dans le dossier principal du projet.
5. Lancez le fichier de démarrage fourni.
6. Sélectionnez votre fichier `game_scarlett_master.exe`.
7. Choisissez votre profil graphique.
8. Démarrez.

**Aucune compilation manuelle n'est nécessaire pour utiliser cette distribution.**

---

## 🎮 RACCOURCIS EN JEU

| Touche | Fonction |
|---|---|
| `F10` | Menu FSR / Frame Generation 2× |
| `F9` | Télémétrie FPS / VRAM |
| `F7` | Mode première personne |

---

## 🖼️ GALERIE — CAPTURES DE RÉFÉRENCE

Captures communiquées sur la configuration AMD RX 5700 XT en 1920 × 1080.

| Scène | Capture |
|---|---|
| Aéroport de Vice City | À ajouter |
| Palmiers et circulation | À ajouter |
| Test de charge à 9 285 draws | À ajouter |
| Intérieur et taxi | À ajouter |
| Géométrie des arbres | À ajouter |
| Rue et éclairage HDR | À ajouter |

---

## 👤 CRÉDITS ET PROJET ORIGINAL

Un grand merci à **Fall3D2**, créateur et développeur du projet original LARP-FALL.

- Projet original : https://github.com/Fall3D2/Larp-Fall
- Auteur original : https://github.com/Fall3D2

Cette distribution est une version précompilée et adaptée du projet original.

Le développement initial, le travail technique et la création du projet restent pleinement crédités à leur auteur.

---

## ⚖️ INFORMATIONS LÉGALES

Ce dépôt ne contient pas les fichiers propriétaires ni les ressources originales d'un jeu.

L'utilisateur doit fournir ses propres fichiers de jeu, notamment `game_scarlett_master.exe`, obtenus légalement.

LARP-FALL est un projet indépendant et n'est ni affilié ni officiellement soutenu par les développeurs ou éditeurs du jeu concerné.

---

## REMERCIEMENTS

Merci à Fall3D2 pour la création et le développement du projet original LARP-FALL.

Cette édition précompilée a pour ambition de rendre le projet plus accessible, particulièrement aux utilisateurs de cartes graphiques AMD anciennes.

**Une approche axée sur la compatibilité, la stabilité et l'exploitation du matériel existant.**

---

# LARP-FALL v3.0

### AMD RDNA 1 / GPU ANCIEN EDITION

**Moins de configuration. Une installation simplifiée. Une expérience pensée pour les GPU ANCIEN.**