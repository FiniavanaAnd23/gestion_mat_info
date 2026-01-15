<?php require 'includes/tete.php'; require '../backend/connection.php';
if(isset($_POST['btnadd'])){
	$add = $dbconn->prepare('INSERT INTO intervenant VALUES (:num, :nom, :temps)');
	$add->bindValue(':num', $_POST['num'], PDO::PARAM_STR);
	$add->bindValue(':nom', $_POST['nom'], PDO::PARAM_STR);
	$add->bindValue(':temps', $_POST['temps'], PDO::PARAM_STR);
	$add->execute();

					}

if (isset($_POST['btnsup'])) {

	$numero=$_POST['numsup'];
 	$re = $dbconn->prepare("DELETE FROM `intervenant` WHERE Numero_intervenant = '$numero'");
	$re->execute();
						}

	?>

<form method="POST" action="">
	<p>
		<label for="num">Numéro</label>
		<input type="text" id="num" name="num">
	</p>
	<p>
		<label for="nom">Nom</label>
		<input type="text" id="nom" name="nom">
	</p>
	<p>
		<label for="temps">Durée (en heure)</label>
		<input type="text" id="temps" name="temps">
	</p>
	<p><input type="submit" name="btnadd"></p>
</form>

<form method="POST" action="">
	<table>
		<th>SUPPRESSION DES INTERVENTIONS</th>
		<tr>
			<td>saisir le numero:</td>
			<td><input type="text" name="numsup"></td>
		</tr>
		<tr>
			<td></td>
			<td><input type="submit" value="Supprimer" name="btnsup"></td>
		</tr>
	</table>
</form>

<?php require 'includes/pied.php'; ?>							