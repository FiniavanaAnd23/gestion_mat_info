<?php 
	require 'connection.php';
	$q = $dbconn->prepare('SELECT *FROM intervenant');
	$q->execute();
	$red = $q->fetchAll(PDO::FETCH_OBJ);
	?>
	<table>
 		<tr>
 			<td>Numero</br></td>
 			<td>Nom</br></td>
 			<td>taux horaire</br></td>
 			<td>prestation</br></td>
 		</tr>
 	</table>
<?php 	
	foreach ($red as $key){
	<table>
		<tr>
			<td><?php echo $key->Numero_Intervenant; ?></br></td>
			<td><?php echo $key->Nom_Intervenant; ?></br></td>
			<td><?php echo $key->Taux_Horaire; ?></br></td>
			<td><?php echo $key->prestation; ?></br></td>
		</tr>
	</table>
}
?>


