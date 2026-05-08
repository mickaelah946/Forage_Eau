# Projet Forage Eau - Spring MVC ☕

## 📋 Vue d'ensemble
Une application Spring Boot MVC pour gérer les demandes de forage d'eau avec gestion géographique (Régions → Districts → Communes) et historique des statuts.

## 🛠️ Technologies utilisées
- **Spring Boot 4.0.6**
- **Java 17**
- **JPA/Hibernate**
- **MySQL**
- **JSP + Bootstrap 5**
- **Maven**

## 📁 Structure du projet

```
src/main/
├── java/com/test/salama/
│   ├── entity/              # Entités JPA
│   ├── repository/          # Repositories JPA
│   ├── service/             # Logique métier
│   └── controller/          # Contrôleurs MVC + AJAX
├── resources/
│   ├── application.properties  # Configuration
│   └── data.sql            # Script d'initialisation BD
└── webapp/WEB-INF/views/
    ├── demandes/           # Vues des demandes
    └── clients/            # Vues des clients
```

## 🚀 Installation & Démarrage

### 1. Prérequis
- JDK 17 ou supérieur
- Maven 3.6+
- MySQL 8.0+

### 2. Configuration de la base de données

Créer la base de données MySQL:
```sql
CREATE DATABASE forage_eau CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

### 3. Configuration d'application.properties
Éditer `src/main/resources/application.properties`:
```properties
spring.datasource.url=jdbc:mysql://localhost:3306/forage_eau
spring.datasource.username=root
spring.datasource.password=  # Votre mot de passe
```

### 4. Démarrer l'application
```bash
mvn clean install
mvn spring-boot:run
```

L'application sera disponible à: **http://localhost:8080/forage-eau**

## 📊 Structure de la Base de Données

| Table | Description |
|-------|-------------|
| **region** 🗺️ | Régions géographiques |
| **district** 📍 | Districts (liés aux régions) |
| **commune** 🏘️ | Communes (liées aux districts) |
| **client** 👤 | Clients/Demandeurs |
| **statut** 🔄 | États possibles des demandes |
| **demande** 🏗️ | Demandes de forage |
| **statut_demande** 📜 | Historique des changements de statut |

## 🎯 Fonctionnalités principales

### 1. Gestion des Demandes
- ✅ Créer une nouvelle demande
- ✅ Voir la liste de toutes les demandes
- ✅ Afficher les détails d'une demande
- ✅ Supprimer une demande

### 2. Hiérarchie Géographique
- ✅ Sélection dynamique Région → District → Commune
- ✅ Chargement AJAX des listes dépendantes

### 3. Historique des Statuts
- ✅ Ajout automatique du statut initial lors de création
- ✅ Modification du statut avec commentaire
- ✅ Affichage complet de l'historique avec dates

### 4. Gestion des Clients
- ✅ Ajouter un nouveau client
- ✅ Consulter la liste des clients
- ✅ Voir les détails et les demandes associées

## 📍 Endpoints principaux

| Route | Méthode | Description |
|-------|---------|-------------|
| `/demandes` | GET | Liste de toutes les demandes |
| `/demandes/nouveau` | GET | Formulaire de création |
| `/demandes/save` | POST | Sauvegarder une nouvelle demande |
| `/demandes/{id}` | GET | Détails d'une demande |
| `/demandes/{id}/change-status` | POST | Changer le statut |
| `/clients` | GET | Liste de tous les clients |
| `/api/districts?regionId=X` | GET | Districts d'une région (AJAX) |
| `/api/communes?districtId=X` | GET | Communes d'un district (AJAX) |

## 🔧 Exemples d'utilisation

### Créer une demande
```
1. Aller à: /forage-eau/demandes/nouveau
2. Remplir le formulaire
3. Sélectionner Région → District → Commune
4. Cliquer "Créer"
```

### Changer le statut d'une demande
```
1. Afficher les détails: /forage-eau/demandes/{id}
2. Section "Changer le Statut"
3. Sélectionner nouveau statut
4. Ajouter commentaire
5. Cliquer "Mettre à jour"
```

## 📝 Notes importantes

- Les districts se chargent dynamiquement quand vous sélectionnez une région
- Les communes se chargent dynamiquement quand vous sélectionnez un district
- Chaque changement de statut est enregistré dans l'historique avec date et heure
- La base de données se crée automatiquement au premier démarrage (ddl-auto=update)

## 🐛 Dépannage

**Erreur de connexion BD:**
- Vérifier que MySQL est lancé
- Vérifier les identifiants dans `application.properties`

**Port déjà utilisé:**
- Changer le port dans `application.properties`: `server.port=8081`

**Vues JSP non trouvées:**
- Vérifier le chemin des fichiers `.jsp` dans `/webapp/WEB-INF/views/`

## 📚 Documentation complémentaire

- [Spring Boot Documentation](https://spring.io/projects/spring-boot)
- [Spring Data JPA](https://spring.io/projects/spring-data-jpa)
- [JSP Guide](https://www.oracle.com/java/technologies/serverpage-jsppage.html)

---
**Développé avec ❤️ pour le projet Forage Eau**
