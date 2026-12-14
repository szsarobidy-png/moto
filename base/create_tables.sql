-- ============================================================
-- TP Préparation Examen - Décembre 2026
-- Coopérative de livraison à moto - Antananarivo
-- create_tables.sql  (MySQL 8+ / MariaDB 10.2+)
-- ============================================================

DROP DATABASE IF EXISTS livraison_moto;
CREATE DATABASE livraison_moto CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE livraison_moto;

-- ---------- Tables de référence ----------
CREATE TABLE moto (
    id               INT AUTO_INCREMENT PRIMARY KEY,
    immatriculation  VARCHAR(20) NOT NULL UNIQUE,
    modele           VARCHAR(50)
) ENGINE=InnoDB;

CREATE TABLE livreur (
    id      INT AUTO_INCREMENT PRIMARY KEY,
    nom     VARCHAR(50) NOT NULL,
    prenom  VARCHAR(50) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE depot (
    id   INT AUTO_INCREMENT PRIMARY KEY,
    nom  VARCHAR(80) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE zone (
    id   INT AUTO_INCREMENT PRIMARY KEY,
    nom  VARCHAR(80) NOT NULL UNIQUE
) ENGINE=InnoDB;

-- Distance connue à l'avance pour chaque couple (dépôt de départ, zone de livraison)
CREATE TABLE distance (
    depot_id  INT NOT NULL,
    zone_id   INT NOT NULL,
    km        DECIMAL(6,2) NOT NULL CHECK (km > 0),
    PRIMARY KEY (depot_id, zone_id),
    FOREIGN KEY (depot_id) REFERENCES depot(id),
    FOREIGN KEY (zone_id)  REFERENCES zone(id)
) ENGINE=InnoDB;

-- ---------- Tournées ----------
-- Une tournée = 1 moto + 1 livreur (donc un livreur ne change jamais de moto en cours de tournée)
CREATE TABLE tournee (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    moto_id     INT NOT NULL,
    livreur_id  INT NOT NULL,
    depot_id    INT NOT NULL,
    zone_id     INT NOT NULL,
    date_debut  DATETIME NOT NULL,
    date_fin    DATETIME NOT NULL,
    recette     DECIMAL(12,2) NOT NULL DEFAULT 0 CHECK (recette >= 0),
    carburant   DECIMAL(12,2) NOT NULL DEFAULT 0 CHECK (carburant >= 0),
    CHECK (date_fin > date_debut),
    FOREIGN KEY (moto_id)    REFERENCES moto(id),
    FOREIGN KEY (livreur_id) REFERENCES livreur(id),
    FOREIGN KEY (depot_id, zone_id) REFERENCES distance(depot_id, zone_id)
) ENGINE=InnoDB;

-- ---------- Pannes ----------
CREATE TABLE panne (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    moto_id     INT NOT NULL,
    date_debut  DATE NOT NULL,
    date_fin    DATE NOT NULL,
    CHECK (date_fin >= date_debut),
    FOREIGN KEY (moto_id) REFERENCES moto(id)
) ENGINE=InnoDB;

-- ---------- Salaire (paramètres historisés) ----------
-- Versement minimum par moto, avec date d'application
CREATE TABLE versement_minimum (
    id                INT AUTO_INCREMENT PRIMARY KEY,
    moto_id           INT NOT NULL,
    montant           DECIMAL(12,2) NOT NULL CHECK (montant >= 0),
    date_application  DATE NOT NULL,
    FOREIGN KEY (moto_id) REFERENCES moto(id)
) ENGINE=InnoDB;

-- Pourcentages (25 % et 8 %) : on N'UPDATE JAMAIS, on AJOUTE une ligne avec une nouvelle date.
-- Ainsi les anciens salaires restent corrects.
CREATE TABLE parametre_salaire (
    id                INT AUTO_INCREMENT PRIMARY KEY,
    pct_haut          DECIMAL(5,2) NOT NULL,   -- si versement >= minimum (ex : 25)
    pct_bas           DECIMAL(5,2) NOT NULL,   -- si versement <  minimum (ex : 8)
    date_application  DATE NOT NULL
) ENGINE=InnoDB;
