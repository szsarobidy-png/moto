<!DOCTYPE html>
<html lang="fr">
<head>
	<meta charset="UTF-8">
	<title>Liste journalière des motos</title>
</head>
<body>
	<h1>Liste journalière des motos et livreurs</h1>

	<table>
		<thead>
			<tr>
				<th>Jour</th>
				<th>Moto</th>
				<th>Livreur</th>
				<th>Kilomètres effectués</th>
				<th>Montant recette (Ar)</th>
				<th>Montant carburant (Ar)</th>
			</tr>
		</thead>
		<tbody>
			<?php foreach ($lignes as $l): ?>
			<tr>
				<td><?= htmlspecialchars($l['jour']) ?></td>
				<td><?= htmlspecialchars($l['moto']) ?></td>
				<td><?= htmlspecialchars($l['livreur']) ?></td>
				<td class="num"><?= number_format((float)$l['km_effectues'], 1, ',', ' ') ?></td>
				<td class="num"><?= number_format((float)$l['montant_recette'], 0, ',', ' ') ?></td>
				<td class="num"><?= number_format((float)$l['montant_carburant'], 0, ',', ' ') ?></td>
			</tr>
			<?php endforeach; ?>
			<?php if (empty($lignes)): ?>
			<tr><td colspan="6">Aucune tournée enregistrée.</td></tr>
			<?php endif; ?>
		</tbody>
	</table>
</body>
</html> 
