# SQL en pratique · Bibliothèque universitaire

[Lire le cours étudiant de 15 pages](SQL_Bibliotheque_MIC.pdf)

Dans une connexion MySQL 8.4 dédiée, utilisez une base vide avec InnoDB. Ce catalogue est indépendant de l’atelier DDL.

```sql
CREATE DATABASE mic_bibliotheque;
USE mic_bibliotheque;
```

Si ce nom est déjà utilisé, choisissez une autre base vide. Ne réinitialisez pas votre base de travail.

1. [Initialiser le catalogue](scripts/01_catalogue.sql) une seule fois. Vérifiez les trois pays, cinq auteurs et six livres.
2. [Exécuter les exemples](scripts/02_exemples.sql) dans l’ordre, sur la même connexion. Prédisez les résultats et comparez-les aux tableaux des pages 3 à 12.
3. Réalisez le défi de la page 13 avant de lire les pages 14 et 15 ou [le script de correction](scripts/03_corrections.sql).

Les exemples utilisent des transactions pour annuler les changements de démonstration. Les contrôles locaux des scripts ont été réalisés sous SQLite avec BEGIN pour START TRANSACTION. La validation sur un serveur MySQL reste à faire.
