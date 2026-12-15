# TP6 - Base de données Cluedo

Dépôt GitHub : https://github.com/LohanCode/tp6-cluedo

## Lancer le projet

Exécuter les scripts du dossier sql dans cet ordre :

1. 01\_creation.sql (supprime et recrée la base)
2. 02\_donnees.sql
3. 03\_requetes.sql
4. 04\_fonctions\_procedures.sql
5. 05\_tests.sql (une ligne à la fois, certaines erreurs sont voulues)

## Documentation

* [MCD](conception/MCD.md)
* [MLD](conception/MLD.md)
* [MPD](conception/MPD.png)

## Choix de conception

* Trois liens vers Carte pour garantir un suspect, une arme et un lieu.
* Une seule accusation par joueur et par partie.
* Le taux de victoire est calculé sur toutes les participations.
* La règle des 3 à 6 joueurs est à vérifier par l'application.

