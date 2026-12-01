# Cahier des charges — GéoCommune (Rufisque)

## 1. Contexte et zone d'étude
Observatoire territorial open source dédié à la commune de **Rufisque** (tissu urbain ancien et littoral, forte pression foncière), réalisé dans le cadre du projet intégrateur de Licence 2 Géomatique et Développement d'Application (Semestre 3). Le projet repose exclusivement sur des données ouvertes et des logiciels/outils libres ou gratuits.

## 2. Acteurs et besoins
- **Agent communal** : suit l'évolution du bâti entre 2018 et 2025, identifie les zones exposées aux inondations (bâtiments, parcelles et habitants concernés), consulte l'accessibilité aux postes de santé, la localisation optimale d'un nouveau poste de santé et les fiches parcellaires.
- **Citoyen** : consulte la carte interactive de Rufisque, recherche une parcelle ou consulte sa fiche, visualise les zones exposées aux inondations et les itinéraires vers le poste de santé le plus proche.

## 3. Fonctionnalités attendues (réponses chiffrées et cartographiées)
- **Q1 (Évolution du bâti 2018–2025)** : seuillage des indices NDBI et NDVI sur Sentinel-2 L2A (10 m), carte de changement et validation sur 100 points aléatoires (matrice de confusion, précision globale, Kappa).
- **Q2 (Zones exposées aux inondations)** : croisement des surfaces en eau après hivernage (NDWI ou WOfS) avec les zones basses du MNT (Copernicus DEM GLO-30), comptage des bâtiments, parcelles et habitants exposés, et test du khi-deux selon l'ancienneté du bâti (avant/après 2018).
- **Q3 (Accessibilité et implantation)** : distance routière à chaque poste de santé via pgRouting comparée à un algorithme de Dijkstra en Python, part de population éloignée, et localisation optimale d'un nouveau poste de santé par modèle p-médian.
- **Parcellaire et application web** : numérisation d'environ 300 parcelles sans erreur topologique avec données fictives (propriétaires/titres fonciers), recherche de parcelle, fiche parcellaire, couches WMS/WFS via GeoServer, API Python et interface React + MapLibre GL JS.

## 4. Contraintes techniques
- Système de coordonnées projeté : **UTM 28N (`EPSG:32628`)**.
- Données ouvertes uniquement, avec mentions d'attribution des licences sur les cartes et l'application.
- Pile conteneurisée déployée sous Linux (Ubuntu Server) via Docker Compose, Nginx en HTTPS, pipeline CI et sauvegarde quotidienne `pg_dump` par `cron`.