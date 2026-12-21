-- MySQL 8.4 / InnoDB. Dans une base de TP vide et dédiée.
-- Exemple à exécuter séparément si vous disposez des droits :
-- CREATE DATABASE mic_bibliotheque;
-- USE mic_bibliotheque;
CREATE TABLE Pays (
 code CHAR(2) PRIMARY KEY,
 nom VARCHAR(40) NOT NULL
);
CREATE TABLE Auteur (
 id INT PRIMARY KEY,
 prenom VARCHAR(40) NOT NULL,
 code CHAR(2),
 FOREIGN KEY (code) REFERENCES Pays(code)
);
CREATE TABLE Livre (
 ref INT PRIMARY KEY,
 intitule VARCHAR(50) NOT NULL,
 auteur INT NOT NULL,
 nb_pages INT NOT NULL CHECK (nb_pages > 0),
 emprunts INT CHECK (emprunts >= 0),
 FOREIGN KEY (auteur) REFERENCES Auteur(id)
);
INSERT INTO Pays VALUES ('SN','Sénégal'),('ML','Mali'),('GN','Guinée');
INSERT INTO Auteur VALUES (1,'Awa','SN'),(2,'Iba','ML'),(3,'Nafi','SN'),(4,'Ali',NULL),(5,'Nina','GN');
INSERT INTO Livre VALUES
(11,'Soleil',1,180,100),(12,'Sable',1,240,300),(13,'Nuit',2,210,200),
(14,'Source',2,180,0),(15,'Mer',3,300,500),(16,'Rive',4,240,NULL);
