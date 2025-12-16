# LogMaster - Application de gestion de logs et commandes

## 🚀 Configuration rapide

### Prérequis
- XAMPP (avec MySQL/MariaDB)
- Java 11+
- Maven
- Tomcat 10

### Étapes d'installation

#### 1. Démarrer XAMPP
- Ouvrez XAMPP Control Panel
- Démarrez **MySQL** (bouton Start)
- Démarrez **Apache** si nécessaire

#### 2. Créer la base de données
Ouvrez **phpMyAdmin** (http://localhost/phpmyadmin) ou la console MySQL et exécutez le fichier `schema.sql` :

```sql
-- Copiez et collez le contenu du fichier schema.sql dans phpMyAdmin
-- OU utilisez la ligne de commande :
mysql -u root -p < schema.sql
```

**Note importante** : Le mot de passe par défaut de XAMPP MySQL est vide (pas de mot de passe).

#### 3. Compiler le projet
```bash
mvn clean package
```

#### 4. Déployer sur Tomcat
- Copiez le fichier `target/logmaster-jee.war` dans le dossier `webapps` de Tomcat
- OU déployez via votre IDE (IntelliJ IDEA / Eclipse)

#### 5. Accéder à l'application
Ouvrez votre navigateur : **http://localhost:8081/logmaster_jee_war_exploded/**

---

## 📋 Structure de la base de données

### Tables principales :
- **users** : Utilisateurs du système
- **products** : Catalogue de produits
- **orders** : Commandes clients
- **order_items** : Détails des articles commandés
- **application_logs** : Logs applicatifs

### Colonnes importantes :
- `application_logs.ts` : Timestamp des logs (colonne timestamp)
- `orders.status` : Statut de la commande (PENDING, PROCESSING, DELIVERED, CANCELLED)

---

## 🔧 Résolution des problèmes

### Erreur : "Unknown column 'ts' in 'field list'"
✅ **Solution** : La table `application_logs` n'a pas été créée correctement.
- Exécutez le fichier `schema.sql` dans phpMyAdmin
- Vérifiez que XAMPP MySQL est démarré

### Erreur de connexion à la base de données
✅ **Vérifications** :
1. XAMPP MySQL est démarré
2. Le nom de la base est `logmaster_db`
3. L'utilisateur est `root` avec un mot de passe vide
4. Le port MySQL est `3306`

### Modification de la configuration DB
Éditez le fichier : `src/main/java/com/logmaster/dao/DB.java`
```java
private static final String URL = "jdbc:mysql://localhost:3306/logmaster_db...";
private static final String USER = "root";
private static final String PASS = ""; // Votre mot de passe MySQL
```

---

## 📚 Fonctionnalités

- ✅ Dashboard avec statistiques en temps réel
- ✅ Gestion des commandes (CRUD)
- ✅ Visualisation des logs applicatifs
- ✅ Filtrage par niveau (INFO, WARNING, ERROR)
- ✅ Interface moderne (Glass UI)

---

## 🛠️ Technologies utilisées

- **Backend** : Java 11, Jakarta EE (Servlets, JDBC)
- **Frontend** : JSP, CSS (Glass morphism)
- **Base de données** : MySQL 8.0 (via XAMPP)
- **Serveur** : Tomcat 10
- **Build** : Maven
- **Pool de connexions** : HikariCP

---

## 📞 Support

Si vous rencontrez des problèmes, vérifiez :
1. Que la base de données `logmaster_db` existe
2. Que toutes les tables sont créées (via `schema.sql`)
3. Que XAMPP MySQL est actif
4. Que le driver MySQL est bien dans `pom.xml`

