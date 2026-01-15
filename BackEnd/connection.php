<?php
    try{
        $dbconn = new PDO('mysql:host=localhost;dbname=gestion_E_Mat_Info','root','');
    }catch(PDOException $e){
        echo $e->getMessage();
    }
?>