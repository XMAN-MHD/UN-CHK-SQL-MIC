# Atelier DDL · Structurer les rayons d’une bibliothèque

**Objectif** — Créer deux tables liées, faire évoluer leur structure et contrôler les contraintes sous MySQL 8.4.

1. Créez une base de test vide avec `CREATE DATABASE mic_structure;` puis `USE mic_structure;`. Si le nom existe, utilisez un autre nom libre.
2. Ouvrez [01_structure.sql](01_structure.sql). Exécutez les instructions une par une. Avant chaque commande, précisez si elle modifie la structure ou les données.
3. Comparez `DESCRIBE Ouvrage;` avant et après ALTER TABLE. Quelle colonne apparaît ?
4. Prévoyez le résultat de la dernière requête. Pourquoi faut-il créer Rayon avant Ouvrage ?

## Mise en pratique

Après le chargement, testez séparément ces trois propositions. Chacune doit échouer pour une raison différente.

```sql
INSERT INTO Rayon VALUES (3,'Informatique');
INSERT INTO Ouvrage VALUES (13,'Probabilités',99,200);
INSERT INTO Ouvrage VALUES (14,'Géométrie',2,-5);
```

<details><summary>Afficher le corrigé</summary>

CREATE et ALTER changent la structure. INSERT ajoute des données. La colonne nb_pages est ajoutée après la création. La référence rayon_id dépend de la clé primaire de Rayon.

| titre | libelle | nb_pages |
|---|---|---:|
| Découvrir SQL | Informatique | 180 |
| Analyse | Mathématiques | 220 |

Les essais violent respectivement l’unicité du libellé, la clé étrangère (rayon 99 absent) et la contrainte de positivité. Le script autorise une pagination inconnue. Pour rendre cette information obligatoire, la colonne doit également être NOT NULL.

</details>
