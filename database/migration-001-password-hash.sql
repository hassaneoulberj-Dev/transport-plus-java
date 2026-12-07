-- À exécuter une fois sur une base transport_demo existante (créée avant le hachage).
-- Élargit la colonne pour les hachages PBKDF2. Les anciens mots de passe en clair
-- sont convertis automatiquement à la prochaine connexion réussie de chaque compte.
USE transport_demo;
ALTER TABLE users MODIFY `password` varchar(255) NOT NULL;
