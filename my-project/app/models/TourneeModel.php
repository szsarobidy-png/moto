<?php

namespace app\models;

class TourneeModel {

	public function __construct(private $db) {}

	/**
	 * Requête 1 : liste par jour des motos et du livreur correspondant,
	 * avec km effectués, montant recette et montant carburant.
	 */
	public function listeJournaliere(): array {
		$sql = "SELECT DATE(t.date_debut)           AS jour,
		               m.immatriculation            AS moto,
		               CONCAT(l.nom, ' ', l.prenom) AS livreur,
		               SUM(d.km)                    AS km_effectues,
		               SUM(t.recette)               AS montant_recette,
		               SUM(t.carburant)             AS montant_carburant
		        FROM tournee t
		        JOIN moto    m ON m.id = t.moto_id
		        JOIN livreur l ON l.id = t.livreur_id
		        JOIN distance d ON d.depot_id = t.depot_id AND d.zone_id = t.zone_id
		        GROUP BY DATE(t.date_debut), m.id, m.immatriculation, l.id, l.nom, l.prenom
		        ORDER BY jour, moto";
		return $this->db->fetchAll($sql);
	}
}
