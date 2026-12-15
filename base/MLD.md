# Modèle logique de données

## Présentation

Ce modèle logique décrit les données d'une coopérative de livraison à moto à Antananarivo. Il est établi à partir du schéma SQL existant dans `create_tables.sql` ; la base cible est `livraison_moto`, configurée pour MySQL.

Les clés primaires sont notées **PK**, les clés étrangères **FK** et les contraintes d'unicité **UNIQUE**. Les montants sont exprimés en ariary. Les champs marqués « obligatoire » ne peuvent pas être nuls.

## Relations

- **MOTO** (`id` PK, `immatriculation` UNIQUE obligatoire, `modele` facultatif)
- **LIVREUR** (`id` PK, `nom` obligatoire, `prenom` obligatoire)
- **DEPOT** (`id` PK, `nom` UNIQUE obligatoire)
- **ZONE** (`id` PK, `nom` UNIQUE obligatoire)
- **DISTANCE** (`depot_id` PK, FK → DEPOT.`id`, `zone_id` PK, FK → ZONE.`id`, `km` obligatoire)
- **TOURNEE** (`id` PK, `moto_id` FK → MOTO.`id`, `livreur_id` FK → LIVREUR.`id`, `depot_id`, `zone_id`, `date_debut`, `date_fin`, `recette`, `carburant`)
  - (`depot_id`, `zone_id`) forme une FK composée vers DISTANCE (`depot_id`, `zone_id`).
- **PANNE** (`id` PK, `moto_id` FK → MOTO.`id`, `date_debut`, `date_fin`)
- **VERSEMENT_MINIMUM** (`id` PK, `moto_id` FK → MOTO.`id`, `montant`, `date_application`)
- **PARAMETRE_SALAIRE** (`id` PK, `pct_haut`, `pct_bas`, `date_application`)

## Description des attributs

| Relation | Attributs et domaines | Règles principales |
|---|---|---|
| **MOTO** | `id` INT ; `immatriculation` VARCHAR(20) ; `modele` VARCHAR(50) | `id` est auto-incrémenté. L'immatriculation est obligatoire et unique. Le modèle est facultatif. |
| **LIVREUR** | `id` INT ; `nom` VARCHAR(50) ; `prenom` VARCHAR(50) | `id` est auto-incrémenté ; le nom et le prénom sont obligatoires. |
| **DEPOT** | `id` INT ; `nom` VARCHAR(80) | `id` est auto-incrémenté ; le nom est obligatoire et unique. |
| **ZONE** | `id` INT ; `nom` VARCHAR(80) | `id` est auto-incrémenté ; le nom est obligatoire et unique. |
| **DISTANCE** | `depot_id` INT ; `zone_id` INT ; `km` DECIMAL(6,2) | La clé primaire est composée de (`depot_id`, `zone_id`). Les deux identifiants référencent respectivement DEPOT et ZONE. La distance est obligatoire et strictement positive. |
| **TOURNEE** | `id` INT ; `moto_id` INT ; `livreur_id` INT ; `depot_id` INT ; `zone_id` INT ; `date_debut` DATETIME ; `date_fin` DATETIME ; `recette` DECIMAL(12,2) ; `carburant` DECIMAL(12,2) | `id` est auto-incrémenté. Tous les identifiants et dates sont obligatoires. La recette et le carburant sont obligatoires, valent 0 par défaut et doivent être positifs ou nuls. La date de fin doit être postérieure à la date de début. Le couple dépôt-zone doit exister dans DISTANCE. |
| **PANNE** | `id` INT ; `moto_id` INT ; `date_debut` DATE ; `date_fin` DATE | `id` est auto-incrémenté ; la moto et les deux dates sont obligatoires. La date de fin doit être égale ou postérieure à la date de début. |
| **VERSEMENT_MINIMUM** | `id` INT ; `moto_id` INT ; `montant` DECIMAL(12,2) ; `date_application` DATE | `id` est auto-incrémenté. La moto, le montant et la date d'application sont obligatoires. Le montant doit être positif ou nul. |
| **PARAMETRE_SALAIRE** | `id` INT ; `pct_haut` DECIMAL(5,2) ; `pct_bas` DECIMAL(5,2) ; `date_application` DATE | `id` est auto-incrémenté ; les pourcentages et la date d'application sont obligatoires. Le schéma ne définit pas de contrainte de plage pour les pourcentages. |

## Associations et cardinalités

- Une **moto** peut être affectée à zéro, une ou plusieurs tournées ; chaque **tournée** utilise exactement une moto.
- Un **livreur** peut effectuer zéro, une ou plusieurs tournées ; chaque **tournée** affecte exactement un livreur.
- Un **dépôt** dessert zéro, une ou plusieurs zones, et une **zone** peut être desservie depuis zéro, un ou plusieurs dépôts. L'association **DISTANCE** matérialise ces couples et porte leur kilométrage.
- Un couple **DISTANCE** peut être utilisé dans zéro, une ou plusieurs tournées ; chaque **tournée** utilise exactement un couple dépôt-zone enregistré.
- Une **moto** peut avoir zéro, une ou plusieurs pannes ; chaque **panne** concerne exactement une moto.
- Une **moto** peut avoir zéro, un ou plusieurs versements minimum historisés ; chaque enregistrement de **VERSEMENT_MINIMUM** concerne exactement une moto.
- **PARAMETRE_SALAIRE** conserve les paramètres de pourcentage par date d'application. Cette relation ne possède pas de clé étrangère.

## Contraintes d'intégrité et limites

Les identifiants sont auto-incrémentés, sauf la clé composée de DISTANCE. Les clés étrangères de DISTANCE, TOURNEE, PANNE et VERSEMENT_MINIMUM assurent l'intégrité référentielle entre les relations. Le schéma valide également les intervalles de dates et les valeurs non négatives ou strictement positives indiquées ci-dessus.

La règle métier selon laquelle une moto ou un livreur ne peut pas être engagé sur deux tournées dont les horaires se chevauchent n'est pas garantie par une contrainte déclarée dans le schéma. Les vérifications prévues dans `requetes.sql` doivent donc être appliquées à la saisie. De même, l'absence de doublons pour une même date d'application dans les tables d'historique n'est pas imposée par une contrainte UNIQUE dans le schéma actuel.
