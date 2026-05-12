# 🚀 GUIDE DE DÉMARRAGE RAPIDE - Forage Eau

## ✅ Statut: PRÊT À L'EMPLOI

Le projet Spring Boot MVC **"Forage Eau"** est complètement développé, compilé et **AVEC DONNÉES DE TEST!**

---

## 🎯 Démarrage en 2 Secondes

### **Lancer l'Application**

Ouvrir PowerShell/Terminal et exécuter:

```bash
cd "d:\S4\web dynamique\ForageEau\salama"
.\mvnw.cmd spring-boot:run
```

**Attendez 10-15 secondes** pour la compilation et le démarrage de Tomcat.

### **Accéder à l'Application**

Ouvrir votre navigateur:
```
http://localhost:8080/forage-eau
```

---

## 📊 Ce qui fonctionne

✅ **Demandes** - Créer, voir, modifier, supprimer demandes de forage  
✅ **Devis** - Gestion complète des devis avec détails d'articles  
✅ **Clients** - Liste des 4 clients de test  
✅ **Formulaires dynamiques** - Sélection Région → District → Commune  

---

## 📁 Données Incluses

**Régions Madagascar** (5):
- Nord, Sud, Est, Ouest, Centre

**Districts** (9):
- Antananarivo Renivohitra, Antsirabe I, Sambava, Toliara II, etc.

**Communes** (10):
- Antananarivo, Alasora, Antsirabe, Toliara, Fianarantsoa, etc.

**Clients Test** (4):
- Jean Dupont, Marie Lemoine, Pierre Martin, Sophie Bernard

**Demandes Test** (4):
- REF-001 à REF-004 avec données complètes

**Devis Test** (4):
- DEVIS-001 à DEVIS-004 avec articles et montants calculés

---

## 🗄️ Base de Données

**Type**: MySQL 8  
**Auto-création**: Oui (Hibernate crée les tables au démarrage)  
**Données initiales**: Chargées automatiquement

---

## 🔗 Menus Principaux

| Page | URL | Description |
|---|---|---|
| Accueil | `/forage-eau` | Dashboard avec stats |
| Demandes | `/forage-eau/demandes` | Gestion des demandes |
| Devis | `/forage-eau/devis` | Gestion des devis |
| Clients | `/forage-eau/clients` | Liste des clients |

---

## 🛑 Arrêter l'Application

Appuyer sur `Ctrl + C` dans le terminal

---

## 📦 Fichier WAR pour Déploiement

Un fichier **WAR** (66.7 MB) pré-généré est disponible:

```
target/salama-0.0.1-SNAPSHOT.war
```

Pour déployer sur Tomcat externe:
1. Copier le WAR vers `$TOMCAT_HOME/webapps/`
2. Renommer en `forage-eau.war` (optionnel)
3. Redémarrer Tomcat
4. Accéder à `http://localhost:8080/forage-eau`

---

## ⚙️ Configuration

**Fichier**: `src/main/resources/application.properties`

```properties
server.port=8080
server.servlet.context-path=/forage-eau
spring.datasource.url=jdbc:mysql://localhost:3306/forage_eau?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true
spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=true
```

---

## 🎨 Technologie Utilisée

- **Framework**: Spring Boot 4.0.6
- **ORM**: Hibernate 7.2.12
- **Base de Données**: MySQL 8
- **Frontend**: JSP + Bootstrap 5
- **Java**: 17
```

---

## 🎯 Fonctionnalités Disponibles

### 📋 **Gestion des Demandes**
- ✅ Créer nouvelle demande
- ✅ Voir la liste de toutes les demandes
- ✅ Consulter les détails
- ✅ Voir l'historique complet des statuts
- ✅ Changer le statut avec commentaire
- ✅ Supprimer une demande

### 👥 **Gestion des Clients**
- ✅ Ajouter un nouveau client
- ✅ Voir la liste des clients
- ✅ Consulter les détails et les demandes associées

### 🗺️ **Hiérarchie Géographique**
- ✅ Sélection dynamique: **Région → District → Commune**
- ✅ Chargement AJAX automatique des listes dépendantes

---

## 📊 Données de Test

À la première utilisation, la BD sera remplie automatiquement avec:

| Entité | Nombre |
|--------|--------|
| Régions | 5 |
| Districts | 9 |
| Communes | 10 |
| Clients | 4 |
| Statuts | 5 |
| Demandes | 4 |
| Changements de statut | 6 |

---

## 🔗 Routes Principales

| URL | Description |
|-----|-------------|
| `/forage-eau/demandes` | Tableau de bord |
| `/forage-eau/demandes/nouveau` | Créer une demande |
| `/forage-eau/demandes/{id}` | Détails d'une demande |
| `/forage-eau/clients` | Liste des clients |
| `/forage-eau/clients/nouveau` | Créer un client |

---

## ⚙️ Configuration Appliquée

✅ **Base de Données:**
- MySQL 8 Dialect
- Auto-création des tables (ddl-auto=update)
- Initialisation SQL automatique

✅ **Framework:**
- Spring Boot 4.0.6
- Java 17
- Maven

✅ **UI:**
- Bootstrap 5
- JSP + JSTL
- AJAX pour chargements dynamiques

---

## 🐛 Dépannage

### Problème: "Cannot connect to database"
**Solution:** Vérifier que:
- MySQL est lancé
- Les identifiants dans `application.properties` sont corrects
- La base `forage_eau` existe

### Problème: "Port 8080 already in use"
**Solution:** Modifier dans `application.properties`:
```properties
server.port=8081
```

### Problème: Les vues JSP ne s'affichent pas
**Solution:** Vérifier que les fichiers `.jsp` existent dans:
```
src/main/webapp/WEB-INF/views/demandes/
src/main/webapp/WEB-INF/views/clients/
```

---

## 📁 Structure du Projet

```
salama/
├── src/main/java/com/test/salama/
│   ├── entity/        → 7 entités JPA
│   ├── repository/    → 7 repositories
│   ├── service/       → 7 services métier
│   └── controller/    → 4 contrôleurs
├── src/main/webapp/WEB-INF/views/
│   ├── demandes/      → 3 vues JSP
│   └── clients/       → 3 vues JSP
├── src/main/resources/
│   ├── application.properties  → Configuration
│   └── data.sql               → Données de test
└── pom.xml            → Dépendances Maven
```

---

## 🎓 Prochaines Étapes (Optionnel)

- [ ] Ajouter authentification (Spring Security)
- [ ] Ajouter validation des données
- [ ] Ajouter pagination
- [ ] Ajouter export PDF/Excel
- [ ] Ajouter graphiques d'analyse
- [ ] Déployer en production

---

## 📞 Support

Consultez les fichiers de documentation:
- **README_SETUP.md** → Guide détaillé d'installation
- **IMPLEMENTATION_SUMMARY.md** → Résumé technique complet

---

## ✨ Vous êtes prêt! 🎉

L'application est **100% fonctionnelle** et prête à être utilisée. Bonne chance! 🚀
