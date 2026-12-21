-- Catalogue initial requis. Exécuter après les exemples.

-- 1   /   Moins de 240 pages
SELECT intitule FROM Livre WHERE nb_pages < 240
ORDER BY nb_pages, intitule;

-- 2 et 3   /   Insérer et cibler
START TRANSACTION;
INSERT INTO Livre (ref, intitule, auteur, nb_pages)
VALUES (24, 'Aube', 5, 185);
ROLLBACK;

-- 4 et 5   /   Motifs et valeurs absentes
SELECT intitule FROM Livre WHERE intitule LIKE '_i__';
SELECT COUNT(*) FROM Livre WHERE emprunts <> 0;

-- 6 et 7   /   Maîtriser les correspondances
SELECT a.prenom, t.intitule FROM Auteur a
LEFT JOIN Livre t ON a.id = t.auteur AND t.nb_pages >= 240
ORDER BY a.id;

-- A   /   Sélection et tri
SELECT t.intitule,a.prenom,t.nb_pages FROM Livre t
JOIN Auteur a ON a.id=t.auteur
WHERE t.nb_pages>=200 AND t.emprunts IS NOT NULL
ORDER BY t.nb_pages DESC,t.intitule;

-- B   /   Préserver les cinq auteurs
SELECT a.prenom,COUNT(t.ref) AS nombre FROM Auteur a
LEFT JOIN Livre t ON a.id=t.auteur AND t.emprunts>=200
GROUP BY a.id,a.prenom ORDER BY a.id;

-- C   /   Recalculer le seuil
SELECT intitule,emprunts FROM Livre
WHERE emprunts > (SELECT AVG(emprunts) FROM Livre)
ORDER BY emprunts DESC;

-- D   /   Tester puis annuler
START TRANSACTION;
SELECT emprunts FROM Livre WHERE ref=16;
UPDATE Livre SET emprunts=100 WHERE ref=16 AND emprunts IS NULL;
SELECT AVG(emprunts) FROM Livre;
ROLLBACK;
SELECT AVG(emprunts) FROM Livre;
