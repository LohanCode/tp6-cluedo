# MPD

![MPD](MPD.png)

Diagramme exporté depuis DBeaver. Certains liens n'apparaissent pas sur l'image, voici toutes les clés étrangères :

| Table | Colonne | Référence |
|---|---|---|
| Partie | id_suspect, id_arme, id_lieu | Carte(id_carte) |
| Partie | id_vainqueur | Joueur(id_joueur) |
| Proposition | id_partie | Partie(id_partie) |
| Proposition | id_joueur, id_refutateur | Joueur(id_joueur) |
| Proposition | id_suspect, id_arme, id_lieu | Carte(id_carte) |
| Accusation | id_partie | Partie(id_partie) |
| Accusation | id_joueur | Joueur(id_joueur) |
| Accusation | id_suspect, id_arme, id_lieu | Carte(id_carte) |
| Participer | id_joueur | Joueur(id_joueur) |
| Participer | id_partie | Partie(id_partie) |
| Detenir | id_partie | Partie(id_partie) |
| Detenir | id_carte | Carte(id_carte) |
| Detenir | id_joueur | Joueur(id_joueur) |
