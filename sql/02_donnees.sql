USE cluedo;

INSERT INTO Joueur (id_joueur, pseudo, nom, prenom, email) VALUES
(1, 'sherlock', 'Martin', 'Léa', 'lea.martin@example.com'),
(2, 'watson', 'Bernard', 'Tom', 'tom.bernard@example.com'),
(3, 'poirot', 'Petit', 'Inès', 'ines.petit@example.com'),
(4, 'marple', 'Durand', 'Noah', 'noah.durand@example.com'),
(5, 'columbo', 'Moreau', 'Jade', 'jade.moreau@example.com'),
(6, 'maigret', 'Simon', 'Adam', 'adam.simon@example.com'),
(7, 'lupin', 'Laurent', 'Hugo', 'hugo.laurent@example.com');

INSERT INTO Carte (id_carte, nom, description, categorie) VALUES
(1, 'Colonel Moutarde', 'Ancien militaire', 'suspect'),
(2, 'Mademoiselle Rose', 'Comédienne', 'suspect'),
(3, 'Professeur Violet', 'Scientifique', 'suspect'),
(4, 'Madame Pervenche', 'Veuve fortunée', 'suspect'),
(5, 'Monsieur Olive', 'Homme d''affaires', 'suspect'),
(6, 'Madame Leblanc', 'Gouvernante', 'suspect'),
(7, 'Poignard', 'Lame ancienne', 'arme'),
(8, 'Revolver', 'Arme à feu', 'arme'),
(9, 'Corde', 'Corde épaisse', 'arme'),
(10, 'Chandelier', 'En laiton', 'arme'),
(11, 'Clé anglaise', 'Outil du garage', 'arme'),
(12, 'Matraque', 'En plomb', 'arme'),
(13, 'Cuisine', 'Rez-de-chaussée', 'lieu'),
(14, 'Salle de bal', 'Salle de réception', 'lieu'),
(15, 'Véranda', 'Donne sur le jardin', 'lieu'),
(16, 'Salle de billard', 'Salle de jeu', 'lieu'),
(17, 'Bibliothèque', 'Remplie de livres', 'lieu'),
(18, 'Bureau', 'Bureau du propriétaire', 'lieu'),
(19, 'Hall', 'Entrée du manoir', 'lieu'),
(20, 'Salon', 'Pièce avec cheminée', 'lieu'),
(21, 'Salle à manger', 'Pièce des repas', 'lieu');

INSERT INTO Partie (id_partie, date_creation, date_debut, date_fin, statut, id_suspect, id_arme, id_lieu, id_vainqueur) VALUES
(1, '2026-09-05 19:45:00', '2026-09-05 20:00:00', '2026-09-05 20:30:00', 'terminee', 1, 7, 13, 1),
(2, '2026-09-19 20:00:00', '2026-09-19 20:15:00', '2026-09-19 20:50:00', 'terminee', 2, 9, 15, 2),
(3, '2026-10-03 18:30:00', '2026-10-03 18:45:00', '2026-10-03 19:12:00', 'terminee', 5, 12, 21, 1),
(4, '2026-10-24 20:15:00', '2026-10-24 20:30:00', '2026-10-24 21:05:00', 'terminee', 3, 8, 17, 3),
(5, '2026-11-07 17:00:00', '2026-11-07 17:15:00', '2026-11-07 17:40:00', 'abandonnee', 4, 10, 18, NULL),
(6, '2026-12-12 20:00:00', '2026-12-12 20:15:00', NULL, 'en_cours', 6, 11, 20, NULL),
(7, '2026-12-14 18:00:00', NULL, NULL, 'en_preparation', 2, 7, 14, NULL);

INSERT INTO Participer (id_partie, id_joueur, position) VALUES
(1, 1, 1), (1, 2, 2), (1, 3, 3),
(2, 2, 1), (2, 1, 2), (2, 4, 3), (2, 3, 4),
(3, 1, 1), (3, 3, 2), (3, 5, 3),
(4, 3, 1), (4, 2, 2), (4, 1, 3), (4, 5, 4),
(5, 4, 1), (5, 5, 2), (5, 6, 3),
(6, 1, 1), (6, 2, 2), (6, 3, 3), (6, 4, 4),
(7, 5, 1), (7, 6, 2);

-- Distribution des cartes à tour de rôle, sans celles de la solution
INSERT INTO Detenir (id_partie, id_carte, id_joueur)
SELECT d.id_partie, d.id_carte, pa.id_joueur
FROM (
    SELECT p.id_partie, c.id_carte,
           ROW_NUMBER() OVER (PARTITION BY p.id_partie ORDER BY c.id_carte) AS numero,
           (SELECT COUNT(*) FROM Participer x WHERE x.id_partie = p.id_partie) AS nb_joueurs
    FROM Partie p
    INNER JOIN Carte c ON c.id_carte NOT IN (p.id_suspect, p.id_arme, p.id_lieu)
    WHERE p.statut <> 'en_preparation'
) d
INNER JOIN Participer pa
    ON pa.id_partie = d.id_partie
    AND pa.position = MOD(d.numero - 1, d.nb_joueurs) + 1;

INSERT INTO Proposition (id_partie, id_joueur, id_suspect, id_arme, id_lieu, date_proposition, id_refutateur) VALUES
(1, 1, 3, 8, 14, '2026-09-05 20:05:00', 2),
(1, 2, 1, 8, 15, '2026-09-05 20:10:00', 3),
(1, 3, 5, 7, 13, '2026-09-05 20:16:00', 1),
(1, 1, 1, 7, 13, '2026-09-05 20:25:00', NULL),
(2, 2, 3, 9, 13, '2026-09-19 20:20:00', 1),
(2, 1, 5, 9, 15, '2026-09-19 20:27:00', 3),
(2, 4, 2, 10, 15, '2026-09-19 20:33:00', 3),
(2, 3, 2, 9, 18, '2026-09-19 20:40:00', 4),
(2, 2, 2, 9, 15, '2026-09-19 20:48:00', NULL),
(3, 1, 2, 12, 14, '2026-10-03 18:50:00', 3),
(3, 3, 5, 8, 21, '2026-10-03 18:58:00', 1),
(3, 1, 5, 12, 21, '2026-10-03 19:10:00', NULL),
(4, 3, 2, 8, 13, '2026-10-24 20:35:00', 2),
(4, 2, 3, 9, 17, '2026-10-24 20:42:00', 1),
(4, 1, 5, 8, 17, '2026-10-24 20:50:00', 5),
(5, 4, 2, 10, 14, '2026-11-07 17:20:00', 5),
(5, 5, 4, 12, 18, '2026-11-07 17:28:00', 4),
(6, 1, 3, 11, 14, '2026-12-12 20:20:00', 3),
(6, 2, 6, 9, 13, '2026-12-12 20:26:00', 3),
(6, 3, 6, 11, 15, '2026-12-12 20:33:00', 1),
(6, 4, 2, 11, 20, '2026-12-12 20:40:00', 2),
(6, 1, 6, 12, 20, '2026-12-12 20:47:00', 2);

INSERT INTO Accusation (id_partie, id_joueur, id_suspect, id_arme, id_lieu, date_accusation, est_correcte) VALUES
(1, 2, 1, 8, 13, '2026-09-05 20:20:00', FALSE),
(1, 1, 1, 7, 13, '2026-09-05 20:30:00', TRUE),
(2, 2, 2, 9, 15, '2026-09-19 20:50:00', TRUE),
(3, 5, 6, 12, 21, '2026-10-03 19:05:00', FALSE),
(3, 1, 5, 12, 21, '2026-10-03 19:12:00', TRUE),
(4, 1, 3, 7, 17, '2026-10-24 20:55:00', FALSE),
(4, 3, 3, 8, 17, '2026-10-24 21:05:00', TRUE),
(6, 4, 5, 11, 20, '2026-12-12 20:50:00', FALSE);