# CampusRoom — Gestion des salles universitaires

Application Desktop développée en **Java 17, Swing, MySQL et JDBC**, conformément au Sujet 04 du cours Programmation Orientée Objet Java 2 (2026–2027).

## Fonctionnalités

### 1. Tableau de bord
- Compteur des salles, des enseignants et des réservations du jour.
- Liste chronologique des prochaines réservations.
- Recherche des salles disponibles pour une date et un intervalle horaire choisis.

### 2. Gestion des salles
- CRUD complet : ajouter, modifier, supprimer et afficher.
- Champs : code unique, nom, capacité, bâtiment et type.
- Recherche par code/nom et filtres par bâtiment, type et capacité minimale.
- Capacité strictement positive. Les suppressions d'une salle encore utilisée sont refusées par la clé étrangère.

### 3. Gestion des enseignants
- CRUD complet.
- Champs : matricule unique, nom, département et email unique.
- Recherche par matricule, nom, département ou email.
- Validation des champs obligatoires et du format email.

### 4. Gestion des réservations
- Sélection d'un enseignant et d'une salle existants.
- Saisie de la date, de l'heure de début et de l'heure de fin.
- Ajout, modification, annulation et recherche.
- Refus des intervalles invalides et des chevauchements pour une même salle.
- Enregistrement transactionnel JDBC : verrouillage de la salle (`SELECT ... FOR UPDATE`), vérification du conflit, puis `COMMIT` ou `ROLLBACK`.
- Jointure SQL avec les tables Enseignant et Salle pour afficher les libellés.

### 5. Planning et statistiques
- Planning journalier ou hebdomadaire.
- Navigation semaine précédente/suivante et raccourci Aujourd'hui.
- Filtres par salle et enseignant.
- Statistiques des réservations par salle, des heures totales d'occupation (somme des durées) et des réservations par mois.

## Architecture

```text
CampusRoom/
├── src/main/java/
│   ├── model/       # Salle, Enseignant, Reservation
│   ├── dao/         # Accès MySQL avec JDBC et PreparedStatement
│   ├── ui/          # Fenêtre et panels Swing
│   └── util/        # Connexion et validation
├── database/
│   └── campusroom.sql
├── pom.xml
└── README.md
```

Les tables de référence `Batiment` et `TypeSalle` sont incluses dans le script SQL, en plus de `Salle`, `Enseignant` et `Reservation`.

## Installation (Windows / XAMPP / MySQL)

1. Installer **JDK 17** et **Maven**.
2. Démarrer MySQL (par exemple depuis XAMPP).
3. Ouvrir phpMyAdmin ou MySQL Workbench et exécuter tout le fichier `database/campusroom.sql`.
4. Vérifier la configuration JDBC. Par défaut :
   - URL : `jdbc:mysql://localhost:3306/campusroom?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true`
   - utilisateur : `root`
   - mot de passe : vide
5. Si les paramètres MySQL sont différents, définir les variables d'environnement suivantes avant le lancement :
   - `CAMPUSROOM_DB_URL`
   - `CAMPUSROOM_DB_USER`
   - `CAMPUSROOM_DB_PASSWORD`
6. Dans le dossier du projet, lancer :

```bash
mvn clean compile
mvn exec:java
```

Ou ouvrir le dossier dans IntelliJ IDEA / Eclipse / NetBeans, recharger le projet Maven, puis lancer `ui.MainFrame`.

## Jeu de données

Le script crée trois bâtiments, quatre types de salles, deux salles, deux enseignants et une réservation de démonstration pour le lendemain (si le créneau est libre). Les données sont persistantes dans MySQL après fermeture et redémarrage de l'application.

## Démonstration conseillée

1. Ajouter une salle avec un code existant : la base doit refuser le doublon.
2. Ajouter un enseignant, puis essayer un matricule ou un email déjà utilisé.
3. Créer une réservation et créer une deuxième réservation qui chevauche le même créneau et la même salle : elle doit être refusée.
4. Modifier une réservation, puis l'annuler.
5. Vérifier la disponibilité depuis le Dashboard et consulter le Planning.
6. Comparer les nombres de réservations et les heures d'occupation dans Statistiques.
7. Fermer puis relancer l'application et vérifier que les données sont toujours présentes.

## Limites / remarques

- Le projet compile avec Java 17. L'exécution réelle nécessite un serveur MySQL démarré et le script SQL importé.
- La détection des chevauchements est faite dans une transaction JDBC qui verrouille la ligne de la salle pendant la vérification et l'insertion/mise à jour.
- Les dates sont saisies au format `AAAA-MM-JJ`, les heures au format `HH:MM`.
