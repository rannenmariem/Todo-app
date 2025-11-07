import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Importation des modèles et vues principales
import 'package:todoapp/provider/TaskModel.dart';
import 'package:todoapp/view/ListTasksView.dart';
import 'package:todoapp/view/AddTasksView.dart';

/// Configure le modèle global `TaskModel` avec `Provider`.
void main() {
  runApp(
    MultiProvider(
      providers: [
        // Fournit le modèle de gestion des tâches à toute l'application
        ChangeNotifierProvider(create: (context) => TaskModel()),
      ],
      child: const MyApp(),
    ),
  );
}

/// Définit le thème, les routes et la page d'accueil.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ToDo App',

      // Thème principal
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        scaffoldBackgroundColor: Colors.white,
        useMaterial3: true, // Active les nouveaux composants Material 3
      ),

      // Définition des routes nommées
      routes: {
        "listTasks": (context) => const ListTasksView(),
        "Addtask": (context) => const Addtasksview(),
      },

      // Page d’accueil par défaut
      home: const ListTasksView(),
    );
  }
}
