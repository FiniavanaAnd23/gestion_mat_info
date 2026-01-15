<?php require 'includes/teteinterv.php'; include '../backend/connection.php'?>
 <?php 
    $q = $dbconn->prepare('SELECT *FROM intervenant');
	$q->execute();
	$red = $q->fetchAll(PDO::FETCH_OBJ);
	?>
   <table>
 		<tr>
 			<th>Numero</th>
 			<th>Nom</th>
 			<th>taux horaire</th>
 		</tr> 
					<?php 	
						foreach ($red as $key){
					?>
		<tr>
			<td><?php echo $key->Numero_Intervenant; ?></td>
			<td><?php echo $key->Nom_Intervenant; ?></td>
			<td><?php echo $key->Taux_Horaire; ?></td>
		</tr>
	</table>
<?php }?>

<?php require 'includes/pied.php'; ?>