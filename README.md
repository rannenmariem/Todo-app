# 📝 Flutter ToDo App

Une application mobile simple et élégante développée avec **Flutter** pour gérer vos tâches quotidiennes.  
Elle permet d’ajouter, afficher, cocher et organiser les tâches selon leur échéance (aujourd’hui, demain, cette semaine, etc.), avec une **sauvegarde locale automatique** via `SharedPreferences`.

---

## 🚀 Fonctionnalités principales

- ✅ Ajouter, consulter et supprimer des tâches.
- 🕒 Classement automatique des tâches par période :
    - Aujourd’hui
    - Demain
    - Cette semaine
    - Semaine prochaine
    - Ce mois
    - Plus tard
- 💾 Sauvegarde locale persistante (aucune perte après redémarrage).
- 🎨 Interface intuitive avec gestion dynamique des onglets.

---

## 🧠 Aperçu du projet

| Vue principale | Ajout d'une tâche | Liste des tâches |
|:---------------:|:-----------------:|:----------------:|
| ![home.png](screenshots/home.png) | ![add_task.png](screenshots/add_task.png) | ![list_tasks.png](screenshots/list_tasks.png) |

---

## 🛠️ Technologies utilisées

- **Framework :** Flutter
- **Langage :** Dart
- **State Management :** Provider
- **Local Storage :** SharedPreferences
- **Autres packages :**
    - `uuid` (génération d’ID unique pour chaque tâche)
    - `dart_date` (gestion avancée des dates)

---