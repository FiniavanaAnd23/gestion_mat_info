<?php require '../backend/connection.php';
	$num=$_POST['num'];
	$nom=$_POST['nom'];
	$temps=$_POST['temps'];

	$re = $dbconn->prepare("INSERT INTO `intervenant`(`Numero_Intervenant`, `Nom_Intervenant`, `Taux_Horaire`) VALUES('$num','$nom','$temps'");
	$re->execute();
	echo 'valeur ajouter';

?>