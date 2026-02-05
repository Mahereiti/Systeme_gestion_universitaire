CREATE TABLE Utilisateur (
	idUser INTEGER PRIMARY KEY AUTOINCREMENT,
    nom VARCHAR(30),
    prenom VARCHAR(30),
    username VARCHAR(70),
    password VARCHAR(50),
    role VARCHAR(20)
);

CREATE TABLE Module (
	idMod INTEGER PRIMARY KEY AUTOINCREMENT,
    nomMod VARCHAR(50),
    semestre VARCHAR(2),
	evalOk BOOLEAN DEFAULT 0
);

CREATE TABLE Specialite (
	idSpe INTEGER PRIMARY KEY AUTOINCREMENT,
    nomSpe VARCHAR(50),
	annee VARCHAR(30)
);

CREATE TABLE Etudiant (
	idUser INTEGER PRIMARY KEY,
    ine VARCHAR(11) UNIQUE,
    idSpe INTEGER, 
    FOREIGN KEY (idUser) REFERENCES Utilisateur(idUser),
    FOREIGN KEY (idSpe) REFERENCES Specialite(idSpe)
);

CREATE TABLE Evaluation (
	idMod INTEGER,
    idUser INTEGER,
    qualiteSupport INTEGER,
    qualiteEquipe INTEGER,
    tempsTravail INTEGER,
    commentaire VARCHAR(200),
	PRIMARY KEY(idMod, idUser),
    FOREIGN KEY (idMod) REFERENCES Module(idMod),
    FOREIGN KEY (idUser) REFERENCES Etudiant(idUser)
);

CREATE TABLE Note (
	idMod INTEGER,
    idUser INTEGER,
    valeur FLOAT,
    PRIMARY KEY(idMod, idUser),
    FOREIGN KEY (idMod) REFERENCES Module(idMod),
    FOREIGN KEY (idUser) REFERENCES Etudiant(idUser)
);

CREATE TABLE Enseigner (
	idMod INTEGER,
    idUser INTEGER,
	PRIMARY KEY(idMod, idUser),
    FOREIGN KEY (idMod) REFERENCES Module(idMod),
    FOREIGN KEY (idUser) REFERENCES Utilisateur(idUser)
);

CREATE TABLE SpeMod (
    idSpe INTEGER,
    idMod INTEGER,
    PRIMARY KEY (idSpe, idMod),
    FOREIGN KEY (idSpe) REFERENCES Specialite(idSpe),
    FOREIGN KEY (idMod) REFERENCES Module(idMod)
);