# TODO — TP Préparation Examen (Décembre 2026)

**Coopérative de livraison à moto, Antananarivo** — PHP Flight MVC, MySQL ou PostgreSQL

## Consignes de remplissage

- Ce fichier est à placer à la racine du dépôt Git du groupe, sous le nom `TODO.md`.
- Cocher chaque case terminée : `[ ]` devient `[x]`.
- Renseigner la colonne **Statut** : `À faire`, `En cours`, `Fait` ou `Bloqué`.
- Renseigner la colonne **Qui** avec le prénom de la personne responsable.
- Faire un commit à chaque étape cochée, puis pousser sur le dépôt (`git push`) afin de rendre l'avancement visible.
- Indiquer en dernière colonne le point bloquant éventuel ou une remarque courte.

## Identification du groupe

| Champ                             | Valeur                                       |
| --------------------------------- | -------------------------------------------- |
| Étudiant 1 : nom, prénom          | ANAMAHEFA Toky Ny Aina Fahasoavana Stephanie |
| Étudiant 1 : numéro étudiant      | ETU004722                                    |
| Étudiant 1 : user Git             | @princessteph                                |
| Étudiant 2 : nom, prénom          | SOZA Sombiniaina Andry Sarobidy              |
| Étudiant 2 : numéro étudiant      | ETU004680                                    |
| Étudiant 2 : user Git             | @szsarobidy-png                              |
| SGBD choisi (MySQL ou PostgreSQL) | MySQL                                        |
| Lien du dépôt Git                 | https://github.com/szsarobidy-png/moto.git   |
| Date de dernière mise à jour      | 14/12/2026                                   |


## Avancement global

| Partie                                 | Progression (cases cochées / total) |
| -------------------------------------- | ----------------------------------- |
| 0. Préparation                         | 6/ 6                                |
| 1. Conception de la base               | 5/ 8                                |
| 2. Jeu de données de test              | 6/ 6                                |
| 3. Saisie des tournées                 | 0/ 5                                |
| 4. Requêtes : bénéfices et rentabilité | 0/ 6                                |
| 5. Pannes et disponibilité             | 3/ 5                                |
| 6. Salaire des livreurs                | 3/ 7                                |
| 7. Application web (Flight MVC)        | 1/ 7                                |
| 8. Finalisation                        | 0/ 5                                |

---

## 0. Préparation

| ✔   | Tâche                                                                      | Qui       | Statut   | Remarque              |
| --- | -------------------------------------------------------------------------- | --------- | -------- | --------------------- |
| [x] | Dépôt Git créé et partagé avec l'enseignant                                | Sarobidy  | Fait     |                       |
| [x] | Projet Flight MVC installé (`composer install`) et page d'accueil affichée | Stephanie | Fait     |                       |
| [x] | Structure MVC en place (`controllers`, `models`, `views`, `config`)        | Stephanie | Fait     |                       |
| [x] | Connexion à la base configurée et testée                                   | Sarobidy  | Fait     | Config dans `config/` |
| [x] | Répartition des tâches entre les deux membres du binôme                    | Sarobidy  | Fait     | Voir ce fichier       |
| [x] | Lecture complète du sujet et liste des questions au besoin                 | Les deux  | Fait |                       |

## 1. Conception de la base de données

| ✔   | Tâche                                                                                              | Qui       | Statut  | Remarque         |
| --- | -------------------------------------------------------------------------------------------------- | --------- | ------- | ---------------- |
| [ ] | Règles de gestion listées (livreur change de moto d'un jour à l'autre, jamais en cours de tournée) | Les deux  | À faire | À faire ensemble |
| [ ] | Modèle conceptuel de données (MCD) dessiné                                                         | Les deux  | À faire | À faire ensemble |
| [x] | Modèle logique de données (MLD) rédigé                                                             | Sarobidy  | Fait    | Après le MCD     |
| [x] | Tables de référence : motos, livreurs, dépôts, zones de livraison                                  | Sarobidy  | Fait    |                  |
| [x] | Distance en km définie par couple (dépôt de départ, zone de livraison)                             | Sarobidy  | Fait    |                  |
| [x] | Table des tournées : début, fin, recette, carburant, moto, livreur, dépôt, zone                    | Stephanie | Fait    |                  |
| [x] | Table des pannes de moto (date de début, date de fin)                                              | Stephanie | Fait    |                  |
| [x] | Paramètres du salaire : versement minimum par moto, pourcentages 25 % et 8 % (historisés)          | Stephanie | Fait    |                  |

Livrables de cette partie : schéma (image ou PDF) et script `create_tables.sql` dans le dépôt.

## 2. Jeu de données de test

| ✔   | Tâche                                                                         | Qui       | Statut | Remarque |
| --- | ----------------------------------------------------------------------------- | --------- | ------ | -------- |
| [x] | Script `insert_data.sql` créé                                                 | Stephanie | Fait   |          |
| [x] | Au moins 4 motos et 4 livreurs                                                | Stephanie | Fait   |          |
| [x] | Au moins 2 dépôts et 4 zones (ex : Analakely, Ivandry) avec distances         | Sarobidy  | Fait   |          |
| [x] | Tournées réparties sur au moins 2 mois, avec plusieurs tournées par jour      | Sarobidy  | Fait   |          |
| [x] | Cas particuliers présents : un livreur sur deux motos à deux jours différents | Sarobidy  | Fait   |          |
| [x] | Pannes insérées, dont une qui chevauche deux mois                             | Stephanie | Fait   |          |

## 3. Saisie des tournées

| ✔   | Tâche                                                                                               | Qui       | Statut  | Remarque                                   |
| --- | --------------------------------------------------------------------------------------------------- | --------- | ------- | ------------------------------------------ |
| [ ] | Formulaire de saisie : date et heure de début                                                       | Stephanie | À faire |                                            |
| [ ] | Formulaire de saisie : date et heure de fin                                                         | Stephanie | À faire |                                            |
| [ ] | Formulaire de saisie : montant de la recette (frais de livraison encaissés)                         | Stephanie | À faire |                                            |
| [ ] | Formulaire de saisie : montant du carburant                                                         | Stephanie | À faire |                                            |
| [ ] | Contrôle : un livreur ne change pas de moto en cours de tournée, et la fin est postérieure au début | Sarobidy  | À faire | Requête de vérification + message d'erreur |

## 4. Requêtes : bénéfices et rentabilité

| ✔   | Tâche                                                                      | Qui       | Statut | Remarque |
| --- | -------------------------------------------------------------------------- | --------- | ------ | -------- |
| [x] | 1. Liste par jour des motos et du livreur correspondant                    | Sarobidy  | Fait   |          |
| [x] | 1.a Colonne « kilomètres effectués »                                       | Sarobidy  | Fait   |          |
| [x] | 1.b Colonne « montant recette »                                            | Sarobidy  | Fait   |          |
| [x] | 1.c Colonne « montant carburant »                                          | Sarobidy  | Fait   |          |
| [x] | 2. Total du montant bénéfice par moto, avec bénéfice = recette − carburant | Stephanie | Fait   |          |
| [x] | 3. Total du montant bénéfice par jour                                      | Stephanie | Fait   |          |
| [x] | 4. Tournées les plus rentables par jour                                    | Stephanie | Fait   |          |

Livrable : fichier `requetes.sql` contenant les requêtes numérotées comme dans le sujet.

## 5. Pannes et disponibilité

| ✔   | Tâche                                                                                        | Qui       | Statut   | Remarque               |
| --- | -------------------------------------------------------------------------------------------- | --------- | -------- | ---------------------- |
| [ ] | Saisie d'une période de panne pour une moto                                                  | Stephanie | À faire  |                        |
| [x] | 1. Motos disponibles à une date donnée (non en panne à cette date)                           | Sarobidy  | Fait     |                        |
| [x] | 2. Taux de pannes par mois et par moto, en pourcentage (base : 25 jours de travail par mois) | Sarobidy  | Fait     |                        |
| [x] | Cas testé : panne à cheval sur deux mois                                                     | Sarobidy  | Fait     |                        |
| [ ] | Résultats vérifiés à la main sur un exemple                                                  | Les deux  | En cours | Se relire mutuellement |

## 6. Salaire des livreurs

| ✔   | Tâche                                                                                      | Qui       | Statut   | Remarque |
| --- | ------------------------------------------------------------------------------------------ | --------- | -------- | -------- |
| [ ] | Saisie du versement minimum par moto                                                       | Stephanie | À faire  |          |
| [x] | Versement du jour = total des recettes de la moto pour la journée                          | Sarobidy  | Fait     |          |
| [x] | Règle : 25 % du versement si versement ≥ minimum                                           | Sarobidy  | Fait     |          |
| [x] | Règle : 8 % du versement si versement < minimum                                            | Sarobidy  | Fait     |          |
| [ ] | Pourcentages (25 % et 8 %) modifiables depuis l'application                                | Stephanie | À faire  |          |
| [ ] | Affichage du salaire journalier de chaque livreur                                          | Stephanie | À faire  |          |
| [ ] | Vérification : après modification des pourcentages, les anciens salaires restent inchangés | Sarobidy  | En cours |          |

Indice de conception : conserver l'historique des paramètres avec une date d'application, ou enregistrer le pourcentage utilisé au moment du calcul.

## 7. Application web (Flight MVC)

| ✔   | Tâche                                                           | Qui       | Statut   | Remarque |
| --- | --------------------------------------------------------------- | --------- | -------- | -------- |
| [ ] | Routes définies et documentées                                  | Les deux  | En cours |          |
| [x] | Page liste journalière motos / livreurs (requête 1)             | Stephanie | Fait     |          |
| [ ] | Pages bénéfice par moto et bénéfice par jour (requêtes 2 et 3)  | Sarobidy  | À faire  |          |
| [ ] | Page des tournées les plus rentables par jour (requête 4)       | Sarobidy  | À faire  |          |
| [ ] | Pages pannes : saisie, motos disponibles, taux de pannes        | Sarobidy  | À faire  |          |
| [ ] | Page salaire journalier et page de paramétrage des pourcentages | Stephanie | À faire  |          |
| [ ] | Navigation entre les pages (menu)                               | Stephanie | À faire  |          |

## 8. Finalisation

| ✔   | Tâche                                                                                      | Qui       | Statut  | Remarque                                |
| --- | ------------------------------------------------------------------------------------------ | --------- | ------- | --------------------------------------- |
| [ ] | Application testée de bout en bout avec le jeu de données                                  | Les deux  | À faire |                                         |
| [ ] | Dépôt propre : `create_tables.sql`, `insert_data.sql`, `requetes.sql`, schéma, `README.md` | Sarobidy  | À faire |                                         |
| [ ] | `README.md` : installation, identifiants de test, répartition du travail                   | Stephanie | À faire |                                         |
| [ ] | Dernier commit poussé avant l'heure limite                                                 | Sarobidy  | À faire |                                         |
| [ ] | Les deux membres du binôme sont capables d'expliquer toutes les requêtes                   | Les deux  | À faire | Chacun explique les requêtes de l'autre |

---

## Journal de bord 

| Date | Travail réalisé | Difficultés rencontrées | Prochaine étape |
|---|---|---|---|
| 14/12/2026 | Répartition des tâches entre Stephanie et Sarobidy | | Règles de gestion + MCD ensemble |
| 15/12/2026 | Base MySQL créée et chargée (23 tournées), requêtes SQL 1 à 6 testées, connexion Flight/MySQL, page liste journalière | Extension pdo_mysql manquante, host de config | Pages bénéfice par moto / par jour, puis formulaires de saisie|
| | | | |
