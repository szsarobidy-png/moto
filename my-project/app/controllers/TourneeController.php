<?php

namespace app\controllers;

use app\models\TourneeModel;
use flight\Engine;

class TourneeController {

	protected Engine $app;

	public function __construct($app) {
		$this->app = $app;
	}

	// Page : liste journalière motos / livreurs (requête 1)
	public function listeJournaliere() {
		$model  = new TourneeModel($this->app->db());
		$lignes = $model->listeJournaliere();

		$this->app->render('liste_journaliere', [ 'lignes' => $lignes ]);
	}
}
