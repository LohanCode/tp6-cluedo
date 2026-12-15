# MCD

![MCD](MCD.png)

## Choix
- Proposition et Accusation sont des entités, car chacune a sa date et ses trois cartes.
- La position est dans Participer, car elle change d'une partie à l'autre.
- Detenir relie Joueur, Partie et Carte, car les cartes d'un joueur changent à chaque partie.
- Gagner et Refuter sont en 0,1 : une partie peut ne pas avoir de vainqueur et une proposition peut ne pas être réfutée.

## Règles non visibles sur le schéma
- Il faut 3 à 6 joueurs pour commencer une partie.
- Dans une partie, une carte est détenue par un seul joueur.
- Un joueur ne peut faire qu'une seule accusation par partie.
