-- 1. VIDER LES TABLES (pour repartir de zéro)
DELETE FROM Evaluation; DELETE FROM Note; DELETE FROM SpeMod; 
DELETE FROM Enseigner; DELETE FROM Etudiant; DELETE FROM Module; 
DELETE FROM Specialite; DELETE FROM Utilisateur;
INSERT INTO Utilisateur (idUser, nom, prenom, username, password, role) VALUES
(1, 'Admin', 'Super', 'super.admin', 'admin123', 'admin'),
(2, 'Durand', 'Claire', 'claire.durand', 'admin123', 'admin'),
(3, 'Dupont', 'Marie', 'marie.dupont', 'pass123', 'enseignant'),
(4, 'Leroy', 'Thomas', 'thomas.leroy', 'pass123', 'enseignant'),
(5, 'Martin', 'Sophie', 'sophie.martin', 'pass123', 'enseignant'),
(6, 'Durand', 'Lucas', 'lucas.durand', 'pass123', 'etudiant'),
(7, 'Petit', 'Emma', 'emma.petit', 'pass123', 'etudiant'),
(8, 'Bernard', 'Noah', 'noah.bernard', 'pass123', 'etudiant'),
(9, 'Moreau', 'Lina', 'lina.moreau', 'pass123', 'etudiant');

INSERT INTO Specialite (idSpe, nomSpe, annee) VALUES
(1, 'Informatique', 'Licence 3'),
(2, 'Informatique', 'Cycle Ingénieur 2'),
(3, 'Génie Électrique', 'Licence 3');

INSERT INTO Module (idMod, nomMod, semestre) VALUES
(1, 'Programmation Web', 'S1'),
(2, 'Bases de Données', 'S1'),
(3, 'Réseaux Informatiques', 'S2'),
(4, 'Électronique Numérique', 'S2'),
(5, 'Design Graphique', 'S1');

INSERT INTO Etudiant (idUser, ine, idSpe) VALUES
(6, 'INE00000001', 1), (7, 'INE00000002', 1), (8, 'INE00000003', 2), (9, 'INE00000004', 3);

INSERT INTO Enseigner (idMod, idUser) VALUES
(1, 3), (2, 3), (3, 4), (4, 4), (5, 5);

INSERT INTO SpeMod (idSpe, idMod) VALUES
(1, 1), (1, 2), (1, 3), (2, 4), (3, 5);

INSERT INTO Note (idMod, idUser, valeur) VALUES
(1, 6, 14.5), (2, 6, 12.0), (3, 6, 15.0),
(1, 7, 13.0), (2, 7, 16.0), (3, 7, 11.5),
(4, 8, 14.0), (5, 9, 17.0);