<?php require '../backend/connection.php';
	$numero=$_POST['numsup'];
	
	$re = $dbconn->prepare("DELETE FROM `intervenant` WHERE Numero_intervenant = '$numero'");
	$re->execute();
	echo 'valeur supprimer';

?>