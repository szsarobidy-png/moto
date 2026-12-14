-- ============================================================
-- requetes.sql  (MySQL 8+ / MariaDB 10.2+)
-- Hypothèse : la distance (km) de distance(depot, zone) est
-- le kilométrage d'une tournée. Si on veut ALLER + RETOUR,
-- remplacer SUM(d.km) par SUM(d.km * 2).
-- ============================================================
USE livraison_moto;

-- ------------------------------------------------------------
-- 1. Liste par jour des motos et du livreur correspondant
--    a. km effectués  b. montant recette  c. montant carburant
-- ------------------------------------------------------------
SELECT DATE(t.date_debut)               AS jour,
       m.immatriculation                AS moto,
       CONCAT(l.nom, ' ', l.prenom)     AS livreur,
       SUM(d.km)                        AS km_effectues,
       SUM(t.recette)                   AS montant_recette,
       SUM(t.carburant)                 AS montant_carburant
FROM tournee t
JOIN moto    m ON m.id = t.moto_id
JOIN livreur l ON l.id = t.livreur_id
JOIN distance d ON d.depot_id = t.depot_id AND d.zone_id = t.zone_id
GROUP BY DATE(t.date_debut), m.id, m.immatriculation, l.id, l.nom, l.prenom
ORDER BY jour, moto;

-- ------------------------------------------------------------
-- 2. Total du montant bénéfice par moto (bénéfice = recette - carburant)
-- ------------------------------------------------------------
SELECT m.immatriculation AS moto,
       SUM(t.recette - t.carburant) AS total_benefice
FROM moto m
LEFT JOIN tournee t ON t.moto_id = m.id
GROUP BY m.id, m.immatriculation
ORDER BY total_benefice DESC;

-- ------------------------------------------------------------
-- 3. Total du montant bénéfice par jour
-- ------------------------------------------------------------
SELECT DATE(date_debut) AS jour,
       SUM(recette - carburant) AS total_benefice
FROM tournee
GROUP BY DATE(date_debut)
ORDER BY jour;

-- ------------------------------------------------------------
-- 4. Tournées les plus rentables par jour (RANK = garde les ex aequo)
-- ------------------------------------------------------------
SELECT jour, tournee_id, moto, livreur, depart, destination, benefice
FROM (
    SELECT DATE(t.date_debut)           AS jour,
           t.id                         AS tournee_id,
           m.immatriculation            AS moto,
           CONCAT(l.nom, ' ', l.prenom) AS livreur,
           dp.nom                       AS depart,
           z.nom                        AS destination,
           (t.recette - t.carburant)    AS benefice,
           RANK() OVER (PARTITION BY DATE(t.date_debut)
                        ORDER BY (t.recette - t.carburant) DESC) AS rang
    FROM tournee t
    JOIN moto    m  ON m.id  = t.moto_id
    JOIN livreur l  ON l.id  = t.livreur_id
    JOIN depot   dp ON dp.id = t.depot_id
    JOIN zone    z  ON z.id  = t.zone_id
) x
WHERE rang = 1
ORDER BY jour;

-- ============================================================
-- PANNES
-- ============================================================

-- ------------------------------------------------------------
-- 5.1 Motos disponibles à une date donnée (non en panne ce jour-là)
-- ------------------------------------------------------------
SET @date_choisie = '2026-11-30';

SELECT m.id, m.immatriculation, m.modele
FROM moto m
WHERE NOT EXISTS (
    SELECT 1 FROM panne p
    WHERE p.moto_id = m.id
      AND @date_choisie BETWEEN p.date_debut AND p.date_fin
);

-- ------------------------------------------------------------
-- 5.2 Taux de pannes par mois et par moto, en % (base : 25 jours / mois)
--     Une panne à cheval sur 2 mois est découpée par mois.
--     Jours de panne (inclusifs) dans le mois =
--       DATEDIFF(LEAST(fin, dernier_jour_mois), GREATEST(debut, premier_jour_mois)) + 1
-- ------------------------------------------------------------
WITH RECURSIVE mois AS (
    SELECT DATE_SUB(MIN(date_debut), INTERVAL DAYOFMONTH(MIN(date_debut)) - 1 DAY) AS premier_jour
    FROM panne
    UNION ALL
    SELECT DATE_ADD(premier_jour, INTERVAL 1 MONTH)
    FROM mois
    WHERE DATE_ADD(premier_jour, INTERVAL 1 MONTH) <= (SELECT MAX(date_fin) FROM panne)
)
SELECT DATE_FORMAT(mo.premier_jour, '%Y-%m') AS mois,
       m.immatriculation                      AS moto,
       COALESCE(SUM(
           DATEDIFF(LEAST(p.date_fin, LAST_DAY(mo.premier_jour)),
                    GREATEST(p.date_debut, mo.premier_jour)) + 1
       ), 0)                                  AS jours_panne,
       ROUND(COALESCE(SUM(
           DATEDIFF(LEAST(p.date_fin, LAST_DAY(mo.premier_jour)),
                    GREATEST(p.date_debut, mo.premier_jour)) + 1
       ), 0) / 25 * 100, 2)                   AS taux_panne_pct
FROM mois mo
CROSS JOIN moto m
LEFT JOIN panne p
       ON p.moto_id = m.id
      AND p.date_debut <= LAST_DAY(mo.premier_jour)
      AND p.date_fin   >= mo.premier_jour
GROUP BY mo.premier_jour, m.id, m.immatriculation
ORDER BY mois, moto;

-- ============================================================
-- SALAIRE
-- ============================================================

-- ------------------------------------------------------------
-- 6.1 Salaire journalier de chaque livreur
--   versement du jour = total des recettes de la MOTO pour la journée
--   >= versement minimum -> pct_haut (25 %), sinon pct_bas (8 %)
--   Paramètres (minimum et %) pris à la date du jour concerné :
--   les anciens salaires ne changent pas si on ajoute de nouveaux paramètres.
-- ------------------------------------------------------------
WITH v_moto AS (
    SELECT DATE(date_debut) AS jour, moto_id, SUM(recette) AS versement
    FROM tournee
    GROUP BY DATE(date_debut), moto_id
),
lm AS (
    SELECT DISTINCT DATE(date_debut) AS jour, moto_id, livreur_id
    FROM tournee
)
SELECT lm.jour,
       CONCAT(l.nom, ' ', l.prenom) AS livreur,
       m.immatriculation            AS moto,
       v.versement,
       vm.montant                   AS versement_minimum,
       IF(v.versement >= vm.montant, ps.pct_haut, ps.pct_bas) AS pourcentage,
       ROUND(v.versement * IF(v.versement >= vm.montant, ps.pct_haut, ps.pct_bas) / 100, 2) AS salaire
FROM lm
JOIN v_moto v  ON v.jour = lm.jour AND v.moto_id = lm.moto_id
JOIN livreur l ON l.id = lm.livreur_id
JOIN moto    m ON m.id = lm.moto_id
JOIN versement_minimum vm
  ON vm.moto_id = lm.moto_id
 AND vm.date_application = (SELECT MAX(x.date_application) FROM versement_minimum x
                            WHERE x.moto_id = lm.moto_id AND x.date_application <= lm.jour)
JOIN parametre_salaire ps
  ON ps.date_application = (SELECT MAX(y.date_application) FROM parametre_salaire y
                            WHERE y.date_application <= lm.jour)
ORDER BY lm.jour, livreur;

-- ------------------------------------------------------------
-- Test "anciennes valeurs inchangées" : ajouter de nouveaux pourcentages
-- à partir d'une date, PUIS relancer la requête 6.1
--   INSERT INTO parametre_salaire (pct_haut, pct_bas, date_application)
--   VALUES (30, 10, '2026-12-05');
-- Les jours avant le 05/12 gardent 25 % / 8 %, ceux à partir du 05/12 prennent 30 % / 10 %.
-- ------------------------------------------------------------

-- ------------------------------------------------------------
-- Contrôles pour le formulaire PHP (saisie d'une tournée)
-- :moto, :livreur, :debut, :fin = valeurs saisies
-- Si l'un de ces COUNT(*) > 0 => refuser la saisie.
-- ------------------------------------------------------------
-- Moto déjà occupée sur ce créneau :
--   SELECT COUNT(*) FROM tournee WHERE moto_id = :moto    AND date_debut < :fin AND date_fin > :debut;
-- Livreur déjà occupé sur ce créneau :
--   SELECT COUNT(*) FROM tournee WHERE livreur_id = :livreur AND date_debut < :fin AND date_fin > :debut;
-- Moto en panne ce jour-là :
--   SELECT COUNT(*) FROM panne WHERE moto_id = :moto AND DATE(:debut) BETWEEN date_debut AND date_fin;
