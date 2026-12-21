-- Exécuter dans l’ordre dans une connexion dédiée, après 01_catalogue.sql.

-- 01   /   De la question à la requête
SELECT t.intitule AS titre, t.nb_pages AS pagination
FROM Livre AS t
WHERE t.nb_pages >= 240
ORDER BY pagination DESC, titre ASC;

-- 02   /   Pourquoi le total vaut-il six ?
SELECT COUNT(*) AS nombre FROM Livre;

-- 03   /   Ajouter un titre
START TRANSACTION;
INSERT INTO Livre (ref, intitule, auteur, nb_pages)
VALUES (21, 'Brise', 1, 190);
SELECT ref, intitule, emprunts FROM Livre WHERE ref = 21;

-- 04   /   Insérer un lot
INSERT INTO Livre (ref, intitule, auteur, nb_pages, emprunts)
VALUES (22, 'Pluie', 2, 160, 0), (23, 'Vent', 3, 200, 10);
SELECT ref, intitule, auteur FROM Livre
WHERE ref >= 21 ORDER BY ref;

-- 05   /   Contrôler la cible puis modifier
SELECT ref, nb_pages FROM Livre WHERE ref = 21;
UPDATE Livre SET nb_pages = 195 WHERE ref = 21;
SELECT ref, nb_pages FROM Livre WHERE ref = 21;

-- 06   /   Retirer deux lignes
SELECT ref FROM Livre WHERE ref IN (22, 23) ORDER BY ref;
DELETE FROM Livre WHERE ref IN (22, 23);
SELECT COUNT(*) AS restant FROM Livre;

-- 07   /   Revenir au point de départ
ROLLBACK;
SELECT COUNT(*) AS initial FROM Livre;

-- 08   /   Nom, intervalle et exclusion
SELECT ref, intitule, nb_pages FROM Livre
WHERE nb_pages BETWEEN 180 AND 240
  AND intitule LIKE 'S%' AND NOT (ref = 11)
ORDER BY ref;

-- 09   /   Pourquoi les parenthèses comptent
SELECT intitule FROM Livre
WHERE (auteur = 1 OR auteur = 2) AND nb_pages >= 200
ORDER BY intitule;

-- 10   /   Garder ou éliminer les répétitions
SELECT ALL auteur FROM Livre WHERE ref <= 14 ORDER BY auteur;
SELECT DISTINCT auteur FROM Livre WHERE ref <= 14 ORDER BY auteur;

-- 11   /   Distinguer zéro et NULL
SELECT intitule, emprunts FROM Livre
WHERE emprunts = 0 OR emprunts IS NULL ORDER BY ref;
SELECT COUNT(*) AS connus FROM Livre WHERE emprunts IS NOT NULL;

-- 12   /   Éviter les associations arbitraires
SELECT COUNT(*) AS couples FROM Livre CROSS JOIN Auteur;

-- 13   /   Relier trois tables
SELECT t.intitule, a.prenom, p.nom AS pays
FROM Livre t INNER JOIN Auteur a ON t.auteur = a.id
JOIN Pays p ON a.code = p.code ORDER BY t.ref;

-- 14   /   Jointure naturelle
SELECT prenom, nom FROM Auteur NATURAL JOIN Pays ORDER BY id;

-- 15   /   Conserver toutes les lignes de gauche
SELECT a.prenom, t.intitule FROM Auteur a
LEFT JOIN Livre t ON a.id = t.auteur ORDER BY a.id, t.ref;

-- 16   /   Repérer une absence
SELECT a.prenom FROM Auteur a
LEFT JOIN Livre t ON a.id = t.auteur WHERE t.ref IS NULL;

-- 17   /   Mesurer sur tout le catalogue
SELECT COUNT(*) AS titres, COUNT(emprunts) AS connus,
 SUM(emprunts) AS total, AVG(emprunts) AS moyenne,
 MIN(emprunts) AS mini, MAX(emprunts) AS maxi FROM Livre;

-- 18   /   Une ligne par auteur
SELECT a.id, a.prenom, COUNT(t.ref) AS titres,
 SUM(t.emprunts) AS total FROM Auteur a
LEFT JOIN Livre t ON t.auteur = a.id
GROUP BY a.id, a.prenom ORDER BY a.id;

-- 19   /   WHERE avant les groupes, HAVING après
SELECT auteur, COUNT(*) AS nombre FROM Livre
WHERE nb_pages >= 180 GROUP BY auteur
HAVING COUNT(*) >= 2 ORDER BY auteur;

-- 20   /   Une requête dans une autre
SELECT prenom FROM Auteur WHERE id IN
 (SELECT auteur FROM Livre WHERE nb_pages >= 240) ORDER BY id;

-- 21   /   EXISTS et NOT EXISTS
SELECT a.prenom FROM Auteur a WHERE NOT EXISTS
 (SELECT 1 FROM Livre t WHERE t.auteur = a.id);

-- 22   /   Au moins une sélection
SELECT ref FROM Livre WHERE nb_pages >= 240
UNION SELECT ref FROM Livre WHERE emprunts >= 300 ORDER BY ref;

-- 23   /   Les deux sélections
SELECT ref FROM Livre WHERE nb_pages >= 240
INTERSECT SELECT ref FROM Livre WHERE emprunts >= 300 ORDER BY ref;

-- 24   /   Dans A uniquement
SELECT ref FROM Livre WHERE nb_pages >= 240
EXCEPT SELECT ref FROM Livre WHERE emprunts >= 300 ORDER BY ref;
