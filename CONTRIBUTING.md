# Contribuer — Transport Plus

Ce guide aide à proposer des corrections reproductibles pour ce projet académique.

## Signaler un problème

Décrire le comportement observé, le résultat attendu et les étapes pour reproduire le problème. Indiquer les versions des outils utilisés et joindre un exemple minimal lorsque cela est possible.

## Vérifications adaptées au projet

- Décrire le rôle utilisé (client ou administrateur), les étapes et le résultat attendu pour reproduire un problème.
- Employer une base de démonstration distincte et les paramètres décrits dans le README pour tester les changements.
- Compiler avec `scripts/build.ps1`, puis lancer avec `scripts/run.ps1` dans PowerShell.
- Après une modification des réservations, vérifier la création, les places disponibles, le refus de capacité insuffisante et les effets d’une annulation.
- Ne pas inclure le fichier local `config/database.properties`, le dossier de compilation ni des reçus contenant de vraies coordonnées. Utiliser des exemples fictifs.

## Proposer une modification

Créer une branche dédiée, limiter chaque commit à un changement cohérent et décrire sa motivation. Dans la demande de fusion, préciser les vérifications réalisées, leur résultat et les limites restantes. Actualiser la documentation lorsque le comportement ou les prérequis changent.
