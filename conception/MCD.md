# MCD

![MCD](MCD.png)

Réalisé avec Looping (fichier source : MCD.loo).

## Choix
- Proposition et Accusation sont des entités : un joueur peut en faire plusieurs, et chacune a sa date.
- La position est dans Participer, car elle change d'une partie à l'autre.
- Detenir relie Joueur, Partie et Carte, car les cartes d'un joueur changent à chaque partie.
- Trois associations vers Carte (suspect, arme, lieu) pour la solution, les propositions et les accusations : il en faut exactement un de chaque.
- Gagner est en 0,1 côté Partie : pas de vainqueur si elle est en cours ou abandonnée.
- Refuter est en 0,1 côté Proposition : elle peut rester sans réfutation.

## Règles non visibles sur le schéma
- Il faut 3 à 6 joueurs pour commencer une partie.
- Dans une partie, une carte est détenue par un seul joueur.
- Les cartes de la solution ne sont pas distribuées.
- Un joueur ne peut faire qu'une seule accusation par partie.
