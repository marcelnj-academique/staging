# TP1 – Création de la base de données

## Présentation

Dans ce TP, j'ai utilisé Microsoft Fabric pour stocker et traiter des données météorologiques provenant d'Open-Meteo.

Les données sont récupérées depuis une base Oracle hébergée dans Docker, à l'aide d'une Gateway et d'une activité Copy Data dans Fabric.

Le projet est séparé en deux repositories GitHub : un pour la structure SQL et un pour les traitements Python.

## Structure de la base

La base `DB_INGESTION` contient trois schémas :

- `staging` : stockage des données brutes.
- `intermediate` : transformation des données.
- `mart` : données destinées à l'analyse.

La table d'ingestion contient huit colonnes. Une contrainte d'unicité sur `source`, `external_id` et `payload_hash` permet d'empêcher l'insertion de doublons identiques.

## Cloisonnement des accès

J'ai créé trois rôles pour gérer les permissions :

| Rôle | staging | intermediate | mart |
|---|---|---|---|
| role_staging | SELECT, INSERT | Non accordé | Non accordé |
| role_intermediate | Refusé | SELECT, INSERT | Non accordé |
| role_mart | Refusé | Non accordé | SELECT, INSERT |

Les permissions ont été vérifiées à partir des vues système SQL. Les 14 permissions configurées sont bien présentes. Les tests avec des utilisateurs distincts n'ont pas été réalisés.

## Fichiers du repository

- `001_init_staging.sql` : création des schémas, de la table et des contraintes.
- `users.sql` : création des rôles et gestion des permissions.

## Résultat

La structure de la base est créée et les données provenant d'Oracle ont été importées dans Microsoft Fabric.

Les traitements PySpark sont disponibles dans le repository Python, sur la branche `tp-1`.
