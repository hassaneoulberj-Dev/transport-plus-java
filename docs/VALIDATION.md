# Validation et limites

## Vérifications réalisées

- 12 variantes distinctes compilées : 10 réussites et 2 échecs documentés.
- Version publique compilée après modification de la configuration MySQL, cible Java 17.
- Import de schema.sql puis demo-data.sql dans une base MySQL temporaire isolée.
- Authentification des deux comptes fictifs et rejet d’un mot de passe incorrect.
- Lecture des deux voyages de démonstration.
- Création d’une réservation de deux places et récupération par le client.
- Vérification du passage de 40 à 38 places disponibles.
- Rejet d’une demande de 50 places.
- Chargement de la police Font Awesome.
- Suppression de la base temporaire après les vérifications ; aucune base préexistante modifiée.

## Vérifications ajoutées (hachage et annulation)

- Tests autonomes de `PasswordHasher` (`scripts/test.sh`), exécutés aussi par la CI GitHub Actions.
- Sur MariaDB locale : connexion des comptes de démonstration hachés, rejet d’un mauvais mot de passe, migration d’un mot de passe en clair à la connexion, création d’un compte, mise à jour du profil sans double hachage.
- Réservation de deux places puis annulation : retour de 38 à 40 places ; une seconde annulation est refusée.

## Limites constatées et tests restants

- La concurrence sur les numéros de siège doit être consolidée avant un usage réel.
- Le parcours graphique complet, les formulaires, les statistiques et la mise en page des reçus PDF n’ont pas été testés de bout en bout.
- L’application doit être présentée comme un mini-projet académique, pas comme un service de réservation prêt à exploiter.
