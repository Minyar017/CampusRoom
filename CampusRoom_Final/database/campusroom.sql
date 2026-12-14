CREATE DATABASE IF NOT EXISTS campusroom CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE campusroom;
CREATE TABLE IF NOT EXISTS Batiment(id INT AUTO_INCREMENT PRIMARY KEY, nom VARCHAR(100) NOT NULL UNIQUE);
CREATE TABLE IF NOT EXISTS TypeSalle(id INT AUTO_INCREMENT PRIMARY KEY, libelle VARCHAR(80) NOT NULL UNIQUE);
CREATE TABLE IF NOT EXISTS Salle(id INT AUTO_INCREMENT PRIMARY KEY, code VARCHAR(30) NOT NULL UNIQUE, nom VARCHAR(100) NOT NULL, capacite INT NOT NULL, batiment_id INT NOT NULL, type_id INT NOT NULL, CONSTRAINT ck_salle_capacite CHECK(capacite>0), FOREIGN KEY(batiment_id) REFERENCES Batiment(id), FOREIGN KEY(type_id) REFERENCES TypeSalle(id));
CREATE TABLE IF NOT EXISTS Enseignant(id INT AUTO_INCREMENT PRIMARY KEY, matricule VARCHAR(30) NOT NULL UNIQUE, nom VARCHAR(120) NOT NULL, departement VARCHAR(120) NOT NULL, email VARCHAR(150) NOT NULL UNIQUE);
CREATE TABLE IF NOT EXISTS Reservation(id INT AUTO_INCREMENT PRIMARY KEY, enseignant_id INT NOT NULL, salle_id INT NOT NULL, date_reservation DATE NOT NULL, heure_debut TIME NOT NULL, heure_fin TIME NOT NULL, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, CONSTRAINT ck_reservation_heures CHECK(heure_fin>heure_debut), FOREIGN KEY(enseignant_id) REFERENCES Enseignant(id) ON DELETE RESTRICT, FOREIGN KEY(salle_id) REFERENCES Salle(id) ON DELETE RESTRICT, INDEX idx_reservation_date_salle(date_reservation,salle_id));
INSERT IGNORE INTO Batiment(nom) VALUES('Bloc A'),('Bloc B'),('Bloc C');
INSERT IGNORE INTO TypeSalle(libelle) VALUES('Cours'),('TP'),('Amphithéâtre'),('Réunion');
INSERT IGNORE INTO Salle(code,nom,capacite,batiment_id,type_id) SELECT 'A101','Salle A101',30,b.id,t.id FROM Batiment b,TypeSalle t WHERE b.nom='Bloc A' AND t.libelle='Cours';
INSERT IGNORE INTO Salle(code,nom,capacite,batiment_id,type_id) SELECT 'B202','Laboratoire B202',24,b.id,t.id FROM Batiment b,TypeSalle t WHERE b.nom='Bloc B' AND t.libelle='TP';
INSERT IGNORE INTO Enseignant(matricule,nom,departement,email) VALUES('ENS001','Ahmed Ben Ali','Informatique','ahmed.benali@univ.tn'),('ENS002','Meriem Trabelsi','Mathématiques','meriem.trabelsi@univ.tn');
INSERT INTO Reservation(enseignant_id,salle_id,date_reservation,heure_debut,heure_fin)
SELECT e.id,s.id,CURDATE()+INTERVAL 1 DAY,'09:00:00','10:30:00'
FROM Enseignant e JOIN Salle s ON s.code='A101'
WHERE e.matricule='ENS001'
AND NOT EXISTS (SELECT 1 FROM Reservation r WHERE r.salle_id=s.id AND r.date_reservation=CURDATE()+INTERVAL 1 DAY AND r.heure_debut<'10:30:00' AND r.heure_fin>'09:00:00');
