# demo2

Ce projet est une application web Java basée sur les Servlets, JSP et Maven. Il permet la gestion de commandes, produits, utilisateurs et la consultation de logs via une interface d’administration.

## Fonctionnalités principales

- **Gestion des utilisateurs** : création, modification, suppression, authentification.
- **Gestion des produits** : ajout, édition, suppression, affichage du catalogue.
- **Gestion des commandes** : création de commandes, suivi du statut, affichage des détails.
- **Tableau de bord** : statistiques globales (nombre de commandes, utilisateurs, produits, etc.).
- **Logs** : suivi des actions importantes et consultation des historiques.

## Architecture du projet

- `controller/` : Servlets pour gérer les requêtes HTTP (DashboardServlet, OrderServlet, LogServlet...)
- `dao/` : Accès aux données (CRUD sur les entités via JDBC/JPA)
- `dto/` : Objets de transfert de données (ex : DashboardStats)
- `entity/` : Entités JPA représentant les tables de la base de données (User, Product, Order, etc.)
- `service/` : Logique métier (ex : DashboardService)
- `webapp/WEB-INF/views/` : Pages JSP pour l’interface utilisateur (dashboard, liste des commandes, formulaires...)
- `webapp/css/` : Feuilles de style CSS
- `resources/META-INF/` : Fichiers de configuration (beans.xml, persistence.xml)

## Prérequis

- Java 8 ou supérieur
- Maven 3.x
- Serveur d’application compatible Servlet 3.0+ (Tomcat, Payara, etc.)
- Base de données relationnelle (MySQL, PostgreSQL, etc.)




## Structure des dossiers

```
├── src/
│   ├── main/
│   │   ├── java/org/example/demo2/
│   │   │   ├── controller/
│   │   │   ├── dao/
│   │   │   ├── dto/
│   │   │   ├── entity/
│   │   │   └── service/
│   │   ├── resources/META-INF/
│   │   └── webapp/
│   │       ├── css/
│   │       ├── WEB-INF/
│   │       │   ├── views/
│   │       │   └── css/
│   │       └── index.jsp
│   └── test/
├── pom.xml
└── ...
```

## Exemples d’URL

- Tableau de bord : `/dashboard`
- Liste des commandes : `/orders`
- Détail d’une commande : `/orders/{id}`
- Liste des logs : `/logs`




