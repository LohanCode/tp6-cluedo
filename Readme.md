# TP6 - Base de données Cluedo

Base de données pour gérer des parties de Cluedo (MariaDB 10.4, XAMPP).

## Lancer le projet
Exécuter les scripts du dossier sql dans cet ordre :
1. 01_creation.sql (supprime et recrée la base)
2. 02_donnees.sql
3. 03_requetes.sql
4. 04_fonctions_procedures.sql
5. 05_tests.sql (une ligne à la fois, certaines erreurs sont voulues)

## Documentation
- [MCD](conception/MCD.md)
- [MLD](conception/MLD.md)
- [MPD](conception/MPD.md)

## Choix de conception
- Trois liens vers Carte pour garantir un suspect, une arme et un lieu.
- Une seule accusation par joueur et par partie.
- Le taux de victoire est calculé sur toutes les participations.
- La règle des 3 à 6 joueurs est à vérifier par l'application.

## Utilisation de l'IA
IA utilisée pour m'aider sur la conception et les scripts SQL, testés ensuite sur ma base.
