# 🔧 GUIDE DE RÉSOLUTION - Erreur "Unknown column 'ts'"

## ❌ Problème actuel
Vous voyez l'erreur : **"Unknown column 'ts' in 'field list'"**

Cela signifie que la table `application_logs` n'existe pas ou n'a pas la bonne structure dans votre base de données MySQL.

---

## ✅ SOLUTION EN 3 ÉTAPES

### ÉTAPE 1 : Vérifier que XAMPP MySQL est démarré

1. Ouvrez **XAMPP Control Panel**
2. Vérifiez que **MySQL** affiche "Running" en vert
3. Si non, cliquez sur **Start** à côté de MySQL

---

### ÉTAPE 2 : Créer la base de données

**Option A - Via phpMyAdmin (RECOMMANDÉ)** :

1. Ouvrez votre navigateur
2. Allez sur : http://localhost/phpmyadmin
3. Cliquez sur l'onglet **SQL** en haut
4. Ouvrez le fichier `schema.sql` (dans le dossier du projet)
5. Copiez TOUT le contenu du fichier
6. Collez-le dans la zone de texte de phpMyAdmin
7. Cliquez sur **Exécuter** (bouton en bas à droite)
8. Attendez le message de confirmation

**Option B - Via script batch (RAPIDE)** :

1. Double-cliquez sur le fichier `setup-database.bat`
2. Suivez les instructions à l'écran
3. Appuyez sur une touche pour continuer

**Option C - Via ligne de commande** :

```cmd
cd C:\xampp\mysql\bin
mysql -u root
```

Puis dans MySQL :
```sql
source C:\Users\saad0\Desktop\STUDY\Test_Coding\DATA\logmaster-jee\schema.sql
```

---

### ÉTAPE 3 : Vérifier que les tables sont créées

1. Dans phpMyAdmin, cliquez sur **logmaster_db** dans le menu de gauche
2. Vous devriez voir 5 tables :
   - ✅ application_logs
   - ✅ order_items
   - ✅ orders
   - ✅ products
   - ✅ users

3. Cliquez sur **application_logs**
4. Vérifiez que vous voyez la colonne **ts**

---

### ÉTAPE 4 : Redémarrer votre application

1. Arrêtez Tomcat (si en cours d'exécution)
2. Recompilez le projet :
   ```cmd
   mvn clean package
   ```
3. Redéployez sur Tomcat
4. Accédez à l'application : http://localhost:8081/logmaster_jee_war_exploded/

---

## 🎯 Résultat attendu

Après avoir suivi ces étapes, vous devriez voir :

- ✅ Dashboard fonctionnel avec statistiques
- ✅ Liste des commandes (Orders)
- ✅ Liste des logs applicatifs
- ✅ Aucune erreur "Unknown column"

---

## 🆘 Problèmes persistants ?

### Si l'erreur continue :

1. **Vérifiez la connexion DB** dans `src/main/java/com/logmaster/dao/DB.java` :
   - URL : `jdbc:mysql://localhost:3306/logmaster_db`
   - USER : `root`
   - PASS : `` (vide pour XAMPP par défaut)

2. **Vérifiez les logs Tomcat** pour voir les erreurs détaillées

3. **Recréez la base de données** :
   ```sql
   DROP DATABASE IF EXISTS logmaster_db;
   -- Puis réexécutez schema.sql
   ```

---

## 📝 Commandes utiles

### Vérifier que MySQL fonctionne :
```cmd
C:\xampp\mysql\bin\mysql -u root -e "SHOW DATABASES;"
```

### Voir la structure de la table :
```sql
USE logmaster_db;
DESCRIBE application_logs;
```

### Compter les logs :
```sql
SELECT COUNT(*) FROM application_logs;
```

---

## 🎓 Explication technique

La table `application_logs` doit avoir cette structure :

| Colonne     | Type        | Description                |
|-------------|-------------|----------------------------|
| id          | BIGINT      | Clé primaire auto-incrémentée |
| ts          | TIMESTAMP   | Date/heure du log (timestamp) |
| level       | VARCHAR(20) | Niveau : INFO, WARNING, ERROR |
| event_type  | VARCHAR(100)| Type d'événement          |
| service     | VARCHAR(100)| Nom du service            |
| message     | TEXT        | Message du log            |

Le code Java utilise `rs.getTimestamp("ts")` pour récupérer cette colonne.
Si la colonne n'existe pas → Erreur "Unknown column 'ts'"!

