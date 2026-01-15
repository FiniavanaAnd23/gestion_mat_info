<?php require 'includes/tetemat.php'; include '../backend/connection.php' ?>
 <?php 
    $q = $dbconn->prepare('SELECT *FROM materiel');
	$q->execute();
	$red = $q->fetchAll(PDO::FETCH_OBJ);
	?>
	<table>
		<tr>
 			<th>Numero</th>
 			<th>Designation</th>		
 			<th>Caracteristique</th>
 			<th>Etat</th>
 		</tr>	
	<?php 	
		foreach ($red as $key){
		?>
		<tr>
			<td><?php echo $key->Numero_Materiel; ?></td>
			<td><?php echo $key->Designation; ?></td>
			<td><?php echo $key->Caracteristique; ?></td>
			<td><?php echo $key->Etat; ?></td>
		</tr>
	</table>
	
<?php }?>

<?php require 'includes/pied.php'; ?>