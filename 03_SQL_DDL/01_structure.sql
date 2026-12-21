-- MySQL 8.4. Utiliser une base de test vide distincte de mic_bibliotheque.
-- CREATE DATABASE mic_structure;
-- USE mic_structure;
CREATE TABLE Rayon (
  id INT PRIMARY KEY,
  libelle VARCHAR(60) NOT NULL UNIQUE
);
CREATE TABLE Ouvrage (
  reference_id INT PRIMARY KEY,
  titre VARCHAR(120) NOT NULL,
  rayon_id INT NOT NULL,
  FOREIGN KEY (rayon_id) REFERENCES Rayon(id)
);
ALTER TABLE Ouvrage ADD COLUMN nb_pages INT CHECK (nb_pages > 0);
INSERT INTO Rayon VALUES (1,'Informatique'), (2,'Mathématiques');
INSERT INTO Ouvrage VALUES (11,'Découvrir SQL',1,180), (12,'Analyse',2,220);
SELECT o.titre, r.libelle, o.nb_pages
FROM Ouvrage o JOIN Rayon r ON o.rayon_id=r.id
ORDER BY o.reference_id;
