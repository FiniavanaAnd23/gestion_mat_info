CREATE DATABASE `gestion_E_Mat_Info`;

USE `gestion_E_Mat_Info`;


CREATE TABLE `Materiel` (
  `Numero_Materiel` VARCHAR(11) NOT NULL,
  `Designation` VARCHAR(255) NOT NULL,
  `Caracteristique` VARCHAR(255) NOT NULL,
  `Etat` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`Numero_Materiel`)
);

CREATE TABLE `Entretien` (
  `id_Entretien` INT NOT NULL,
  `date_Intervention` DATETIME NULL,
  `Nb_Heure` VARCHAR(45) NOT NULL,
  `Numero_Materiel` INT NOT NULL,
  `Numero_Intervenant` VARCHAR(255) NOT NULL,
  PRIMARY KEY (`id_Entretien`),
  CONSTRAINT `fk_Entretien_Materiel`
    FOREIGN KEY (`Numero_Materiel`)
    REFERENCES `Materiel` (`Numero_Materiel`),
  CONSTRAINT `fk_Entretien_Intervanant1`
    FOREIGN KEY (`Numero_Intervenant`)
    REFERENCES `Intervenant` (`Numero_Intervenant`)
);

CREATE TABLE `Intervenant` (
  `Numero_Intervenant` VARCHAR(255) NOT NULL,
  `Nom_Intervenant` VARCHAR(255) NOT NULL,
  `Taux_Horaire` INT NOT NULL,
  PRIMARY KEY (`Numero_Intervenant`)
);
 
INSERT INTO `intervenant`(`Numero_Intervenant`, `Nom_Intervenant`, `Taux_Horaire`) VALUES ("N46","RAKOTO",1);
INSERT INTO `intervenant`(`Numero_Intervenant`, `Nom_Intervenant`, `Taux_Horaire`) VALUES ("N47","RAKOTO",1);
INSERT INTO `intervenant`(`Numero_Intervenant`, `Nom_Intervenant`, `Taux_Horaire`) VALUES ("N48","RAKOTO",1);
INSERT INTO `intervenant`(`Numero_Intervenant`, `Nom_Intervenant`, `Taux_Horaire`) VALUES ("N49","RAKOTO",1);
INSERT INTO `intervenant`(`Numero_Intervenant`, `Nom_Intervenant`, `Taux_Horaire`) VALUES ("N12","RAKOTO",1);
INSERT INTO `intervenant`(`Numero_Intervenant`, `Nom_Intervenant`, `Taux_Horaire`) VALUES ("N44","RAKOTO",1);
INSERT INTO `intervenant`(`Numero_Intervenant`, `Nom_Intervenant`, `Taux_Horaire`) VALUES ("N59","RAKOTO",1);
INSERT INTO `intervenant`(`Numero_Intervenant`, `Nom_Intervenant`, `Taux_Horaire`) VALUES ("N50","RAKOTO",1);
INSERT INTO `intervenant`(`Numero_Intervenant`, `Nom_Intervenant`, `Taux_Horaire`) VALUES ("N57","RAKOTO",1);
INSERT INTO `intervenant`(`Numero_Intervenant`, `Nom_Intervenant`, `Taux_Horaire`) VALUES ("N52","RAKOTO",1);
INSERT INTO `intervenant`(`Numero_Intervenant`, `Nom_Intervenant`, `Taux_Horaire`) VALUES ("N51","RAKOTO",1);
INSERT INTO `intervenant`(`Numero_Intervenant`, `Nom_Intervenant`, `Taux_Horaire`) VALUES ("N53","RAKOTO",1);
INSERT INTO `intervenant`(`Numero_Intervenant`, `Nom_Intervenant`, `Taux_Horaire`) VALUES ("N54","RAKOTO",1);
INSERT INTO `intervenant`(`Numero_Intervenant`, `Nom_Intervenant`, `Taux_Horaire`) VALUES ("N55","RAKOTO",1);
INSERT INTO `intervenant`(`Numero_Intervenant`, `Nom_Intervenant`, `Taux_Horaire`) VALUES ("N56","RAKOTO",1);
INSERT INTO `intervenant`(`Numero_Intervenant`, `Nom_Intervenant`, `Taux_Horaire`) VALUES ("N58","RAKOTO",1);

INSERT INTO `materiel`(`Numero_Materiel`, `Designation`, `Caracteristique`, `Etat`) VALUES ("Mat2","UC","SONY","mauvais");
INSERT INTO `materiel`(`Numero_Materiel`, `Designation`, `Caracteristique`, `Etat`) VALUES ("Mat3","UC","SONY","mauvais");
INSERT INTO `materiel`(`Numero_Materiel`, `Designation`, `Caracteristique`, `Etat`) VALUES ("Mat21","UC","SONY","mauvais");
INSERT INTO `materiel`(`Numero_Materiel`, `Designation`, `Caracteristique`, `Etat`) VALUES ("Mat28","UC","SONY","mauvais");
INSERT INTO `materiel`(`Numero_Materiel`, `Designation`, `Caracteristique`, `Etat`) VALUES ("Mat22","UC","SONY","mauvais");
INSERT INTO `materiel`(`Numero_Materiel`, `Designation`, `Caracteristique`, `Etat`) VALUES ("Mat23","UC","SONY","mauvais");
INSERT INTO `materiel`(`Numero_Materiel`, `Designation`, `Caracteristique`, `Etat`) VALUES ("Mat24","UC","SONY","mauvais");