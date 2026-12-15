DROP DATABASE IF EXISTS cluedo;
CREATE DATABASE cluedo CHARACTER SET utf8mb4;
USE cluedo;

CREATE TABLE Joueur(
   id_joueur INT AUTO_INCREMENT,
   pseudo VARCHAR(30) NOT NULL,
   nom VARCHAR(50) NOT NULL,
   prenom VARCHAR(50) NOT NULL,
   email VARCHAR(100) NOT NULL,
   PRIMARY KEY(id_joueur),
   UNIQUE(pseudo),
   UNIQUE(email)
);

CREATE TABLE Carte(
   id_carte INT AUTO_INCREMENT,
   nom VARCHAR(50) NOT NULL,
   description VARCHAR(255) NOT NULL,
   categorie ENUM('suspect', 'arme', 'lieu') NOT NULL,
   PRIMARY KEY(id_carte),
   UNIQUE(nom)
);

CREATE TABLE Partie(
   id_partie INT AUTO_INCREMENT,
   date_creation DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
   date_debut DATETIME,
   date_fin DATETIME,
   statut ENUM('en_preparation', 'en_cours', 'terminee', 'abandonnee') NOT NULL DEFAULT 'en_preparation',
   id_suspect INT NOT NULL,
   id_arme INT NOT NULL,
   id_lieu INT NOT NULL,
   id_vainqueur INT,
   PRIMARY KEY(id_partie),
   FOREIGN KEY(id_suspect) REFERENCES Carte(id_carte),
   FOREIGN KEY(id_arme) REFERENCES Carte(id_carte),
   FOREIGN KEY(id_lieu) REFERENCES Carte(id_carte),
   FOREIGN KEY(id_vainqueur) REFERENCES Joueur(id_joueur),
   CHECK (date_fin >= date_debut)
);

CREATE TABLE Proposition(
   id_proposition INT AUTO_INCREMENT,
   date_proposition DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
   id_partie INT NOT NULL,
   id_joueur INT NOT NULL,
   id_suspect INT NOT NULL,
   id_arme INT NOT NULL,
   id_lieu INT NOT NULL,
   id_refutateur INT,
   PRIMARY KEY(id_proposition),
   FOREIGN KEY(id_partie) REFERENCES Partie(id_partie),
   FOREIGN KEY(id_joueur) REFERENCES Joueur(id_joueur),
   FOREIGN KEY(id_suspect) REFERENCES Carte(id_carte),
   FOREIGN KEY(id_arme) REFERENCES Carte(id_carte),
   FOREIGN KEY(id_lieu) REFERENCES Carte(id_carte),
   FOREIGN KEY(id_refutateur) REFERENCES Joueur(id_joueur)
);

CREATE TABLE Accusation(
   id_accusation INT AUTO_INCREMENT,
   date_accusation DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
   est_correcte BOOLEAN NOT NULL,
   id_partie INT NOT NULL,
   id_joueur INT NOT NULL,
   id_suspect INT NOT NULL,
   id_arme INT NOT NULL,
   id_lieu INT NOT NULL,
   PRIMARY KEY(id_accusation),
   UNIQUE(id_partie, id_joueur),
   FOREIGN KEY(id_partie) REFERENCES Partie(id_partie),
   FOREIGN KEY(id_joueur) REFERENCES Joueur(id_joueur),
   FOREIGN KEY(id_suspect) REFERENCES Carte(id_carte),
   FOREIGN KEY(id_arme) REFERENCES Carte(id_carte),
   FOREIGN KEY(id_lieu) REFERENCES Carte(id_carte)
);

CREATE TABLE Participer(
   id_joueur INT,
   id_partie INT,
   position INT NOT NULL,
   PRIMARY KEY(id_joueur, id_partie),
   UNIQUE(id_partie, position),
   FOREIGN KEY(id_joueur) REFERENCES Joueur(id_joueur),
   FOREIGN KEY(id_partie) REFERENCES Partie(id_partie),
   CHECK (position BETWEEN 1 AND 6)
);

CREATE TABLE Detenir(
   id_partie INT,
   id_carte INT,
   id_joueur INT NOT NULL,
   PRIMARY KEY(id_partie, id_carte),
   FOREIGN KEY(id_partie) REFERENCES Partie(id_partie),
   FOREIGN KEY(id_carte) REFERENCES Carte(id_carte),
   FOREIGN KEY(id_joueur) REFERENCES Joueur(id_joueur)
);