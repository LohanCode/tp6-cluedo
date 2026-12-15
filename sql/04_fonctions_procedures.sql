USE cluedo;

DROP FUNCTION IF EXISTS nb_victoires;
DROP FUNCTION IF EXISTS verifier_accusation;
DROP FUNCTION IF EXISTS combinaison_valide;
DROP PROCEDURE IF EXISTS enregistrer_proposition;
DROP PROCEDURE IF EXISTS enregistrer_accusation;

DELIMITER //

-- 4.1 Nombre de victoires d'un joueur
CREATE FUNCTION nb_victoires(p_joueur INT) RETURNS INT
READS SQL DATA
BEGIN
    RETURN (SELECT COUNT(*) FROM Partie WHERE id_vainqueur = p_joueur);
END //

-- 4.2 Renvoie 1 si la combinaison est la solution de la partie, sinon 0
CREATE FUNCTION verifier_accusation(p_partie INT, p_suspect INT, p_arme INT, p_lieu INT) RETURNS BOOLEAN
READS SQL DATA
BEGIN
    RETURN EXISTS (
        SELECT 1 FROM Partie
        WHERE id_partie = p_partie
          AND id_suspect = p_suspect
          AND id_arme = p_arme
          AND id_lieu = p_lieu
    );
END //

-- Vérifie que les trois cartes existent et sont de la bonne catégorie
CREATE FUNCTION combinaison_valide(p_suspect INT, p_arme INT, p_lieu INT) RETURNS BOOLEAN
READS SQL DATA
BEGIN
    RETURN EXISTS (SELECT 1 FROM Carte WHERE id_carte = p_suspect AND categorie = 'suspect')
       AND EXISTS (SELECT 1 FROM Carte WHERE id_carte = p_arme AND categorie = 'arme')
       AND EXISTS (SELECT 1 FROM Carte WHERE id_carte = p_lieu AND categorie = 'lieu');
END //

-- 4.3 Enregistrer une proposition
CREATE PROCEDURE enregistrer_proposition(
    IN p_partie INT, IN p_joueur INT, IN p_suspect INT, IN p_arme INT, IN p_lieu INT
)
BEGIN
    DECLARE v_statut VARCHAR(20) DEFAULT NULL;

    SELECT statut INTO v_statut FROM Partie WHERE id_partie = p_partie;

    IF v_statut IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Partie introuvable';
    END IF;

    IF v_statut <> 'en_cours' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La partie n''est pas en cours';
    END IF;

    IF NOT EXISTS (SELECT 1 FROM Participer WHERE id_partie = p_partie AND id_joueur = p_joueur) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Le joueur ne participe pas à cette partie';
    END IF;

    IF NOT combinaison_valide(p_suspect, p_arme, p_lieu) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Il faut un suspect, une arme et un lieu valides';
    END IF;

    INSERT INTO Proposition (id_partie, id_joueur, id_suspect, id_arme, id_lieu)
    VALUES (p_partie, p_joueur, p_suspect, p_arme, p_lieu);

    SELECT 'Proposition enregistrée' AS resultat;
END //

-- 4.4 Enregistrer une accusation
CREATE PROCEDURE enregistrer_accusation(
    IN p_partie INT, IN p_joueur INT, IN p_suspect INT, IN p_arme INT, IN p_lieu INT
)
BEGIN
    DECLARE v_statut VARCHAR(20) DEFAULT NULL;
    DECLARE v_correcte BOOLEAN;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    -- deux joueurs ne peuvent pas gagner la même partie en même temps
    SELECT statut INTO v_statut FROM Partie WHERE id_partie = p_partie FOR UPDATE;

    IF v_statut IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Partie introuvable';
    END IF;

    IF v_statut <> 'en_cours' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La partie n''est pas en cours';
    END IF;

    IF NOT EXISTS (SELECT 1 FROM Participer WHERE id_partie = p_partie AND id_joueur = p_joueur) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Le joueur ne participe pas à cette partie';
    END IF;

    -- La partie est en cours : s'il a déjà accusé, il s'est trompé
    IF EXISTS (SELECT 1 FROM Accusation WHERE id_partie = p_partie AND id_joueur = p_joueur) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Le joueur ne peut plus accuser dans cette partie';
    END IF;

    IF NOT combinaison_valide(p_suspect, p_arme, p_lieu) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Il faut un suspect, une arme et un lieu valides';
    END IF;

    SET v_correcte = verifier_accusation(p_partie, p_suspect, p_arme, p_lieu);

    INSERT INTO Accusation (id_partie, id_joueur, id_suspect, id_arme, id_lieu, est_correcte)
    VALUES (p_partie, p_joueur, p_suspect, p_arme, p_lieu, v_correcte);

    IF v_correcte THEN
        UPDATE Partie
        SET statut = 'terminee', date_fin = NOW(), id_vainqueur = p_joueur
        WHERE id_partie = p_partie;
    END IF;

    COMMIT;

    SELECT IF(v_correcte, 'Accusation correcte, partie gagnée', 'Accusation incorrecte') AS resultat;
END //

DELIMITER ;