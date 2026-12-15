USE cluedo;

-- 4.1
SELECT nb_victoires(1); -- 2
SELECT nb_victoires(4); -- 0
SELECT nb_victoires(999); -- 0, joueur inexistant

-- 4.2
SELECT verifier_accusation(1, 1, 7, 13); -- 1, bonne solution
SELECT verifier_accusation(1, 1, 8, 13); -- 0, mauvaise arme
SELECT verifier_accusation(999, 1, 7, 13); -- 0, partie inexistante

-- 4.3
CALL enregistrer_proposition(6, 2, 1, 7, 13); -- OK
CALL enregistrer_proposition(999, 2, 1, 7, 13); -- ERREUR : partie introuvable
CALL enregistrer_proposition(1, 2, 1, 7, 13); -- ERREUR : partie terminée
CALL enregistrer_proposition(6, 5, 1, 7, 13); -- ERREUR : joueur non participant
CALL enregistrer_proposition(6, 2, 7, 1, 13); -- ERREUR : suspect et arme inversés

-- 4.4
CALL enregistrer_accusation(999, 1, 6, 11, 20); -- ERREUR : partie introuvable
CALL enregistrer_accusation(5, 4, 4, 10, 18); -- ERREUR : partie abandonnée
CALL enregistrer_accusation(6, 5, 6, 11, 20); -- ERREUR : joueur non participant
CALL enregistrer_accusation(6, 1, 11, 6, 20); -- ERREUR : suspect et arme inversés
CALL enregistrer_accusation(6, 1, 6, 11, 19); -- Accusation incorrecte
CALL enregistrer_accusation(6, 1, 6, 11, 20); -- ERREUR : ne peut plus accuser
SELECT statut, id_vainqueur FROM Partie WHERE id_partie = 6; -- en_cours, NULL
CALL enregistrer_accusation(6, 2, 6, 11, 20); -- Accusation correcte
SELECT statut, date_fin, id_vainqueur FROM Partie WHERE id_partie = 6; -- terminee, joueur 2
CALL enregistrer_accusation(6, 3, 6, 11, 20); -- ERREUR : partie terminée
SELECT nb_victoires(2); -- 2