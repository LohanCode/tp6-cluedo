# MLD

Clé primaire en gras, clé étrangère précédée de #.

- Joueur (**id_joueur**, pseudo, nom, prenom, email)
- Carte (**id_carte**, nom, description, categorie)
- Partie (**id_partie**, date_creation, date_debut, date_fin, statut, #id_suspect, #id_arme, #id_lieu, #id_vainqueur)
- Proposition (**id_proposition**, date_proposition, #id_partie, #id_joueur, #id_suspect, #id_arme, #id_lieu, #id_refutateur)
- Accusation (**id_accusation**, date_accusation, est_correcte, #id_partie, #id_joueur, #id_suspect, #id_arme, #id_lieu)
- Participer (**#id_joueur, #id_partie**, position)
- Detenir (**#id_partie, #id_carte**, #id_joueur)

id_suspect, id_arme et id_lieu référencent Carte.
id_vainqueur et id_refutateur référencent Joueur et peuvent être NULL.
