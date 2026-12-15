USE cluedo;

-- 3.1 Historique des parties d'un joueur (changer le numéro pour un autre joueur)
SET @id_joueur = 1;

SELECT p.id_partie, p.date_creation,
       (SELECT COUNT(*) FROM Participer x WHERE x.id_partie = p.id_partie) AS nb_participants,
       p.statut,
       v.nom AS vainqueur
FROM Participer pa
INNER JOIN Partie p ON p.id_partie = pa.id_partie
LEFT JOIN Joueur v ON v.id_joueur = p.id_vainqueur
WHERE pa.id_joueur = @id_joueur
ORDER BY p.date_creation DESC;

-- 3.2 Statistiques des joueurs
SELECT j.pseudo,
       COUNT(p.id_partie) AS nb_parties,
       COUNT(CASE WHEN p.id_vainqueur = j.id_joueur THEN 1 END) AS nb_victoires,
       COALESCE(ROUND(100 * COUNT(CASE WHEN p.id_vainqueur = j.id_joueur THEN 1 END)
           / NULLIF(COUNT(p.id_partie), 0), 2), 0) AS taux_victoire
FROM Joueur j
LEFT JOIN Participer pa ON pa.id_joueur = j.id_joueur
LEFT JOIN Partie p ON p.id_partie = pa.id_partie
GROUP BY j.id_joueur, j.pseudo
ORDER BY taux_victoire DESC, j.pseudo;

-- 3.3 Suspects, armes et lieux les plus proposés
SELECT c.categorie, c.nom, COUNT(*) AS nb_propositions
FROM Proposition pr
INNER JOIN Carte c ON c.id_carte IN (pr.id_suspect, pr.id_arme, pr.id_lieu)
GROUP BY c.id_carte, c.categorie, c.nom
ORDER BY c.categorie, nb_propositions DESC, c.nom;

-- 3.4 Parties avec le plus de propositions
SELECT p.id_partie, p.date_debut, p.statut, COUNT(*) AS nb_propositions
FROM Partie p
INNER JOIN Proposition pr ON pr.id_partie = p.id_partie
GROUP BY p.id_partie, p.date_debut, p.statut
HAVING COUNT(*) >= ALL (SELECT COUNT(*) FROM Proposition GROUP BY id_partie)
ORDER BY p.date_debut DESC;

-- 3.5 Joueurs ayant participé à au moins trois parties terminées
SELECT j.pseudo, j.nom, j.prenom, COUNT(*) AS nb_parties
FROM Joueur j
INNER JOIN Participer pa ON pa.id_joueur = j.id_joueur
INNER JOIN Partie p ON p.id_partie = pa.id_partie
WHERE p.statut = 'terminee'
GROUP BY j.id_joueur, j.pseudo, j.nom, j.prenom
HAVING COUNT(*) >= 3
ORDER BY nb_parties DESC, j.pseudo;
