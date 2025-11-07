import 'package:flutter/material.dart';
import 'package:todoapp/widget/ListTasksByTabWidget.dart';
import '../library/globals.dart' as globals;
import '../widget/ListAllTasksWidget.dart';

// Vue principale de l’application ToDoApp.
// Cette page affiche la liste des tâches réparties en plusieurs onglets
// Chaque onglet utilise un widget spécifique pour afficher ses tâches.

class ListTasksView extends StatefulWidget {
  const ListTasksView({super.key});

  @override
  State<ListTasksView> createState() => _ListTasksViewState();
}

class _ListTasksViewState extends State<ListTasksView> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5, // Nombre d’onglets
      child: Scaffold(
        appBar: AppBar(
          title: const Text("List Tasks"),
          bottom: const TabBar(
            isScrollable: true,
            tabs: [
              // Liste des onglets disponibles
              Tab(text: "All"),
              Tab(text: "Today"),
              Tab(text: "Tomorrow"),
              Tab(text: "This week"),
              Tab(text: "Next week"),
            ],
          ),
        ),

        // Corps principal : chaque onglet affiche un widget différent
        body: const TabBarView(
          children: [
            // Liste complète de toutes les tâches
            ListAllTasksWidget(),
            // Listes filtrées selon la période
            ListTasksByTabWidget(tabkey: globals.today),
            ListTasksByTabWidget(tabkey: globals.tomorrow),
            ListTasksByTabWidget(tabkey: globals.thisWeek),
            ListTasksByTabWidget(tabkey: globals.nextWeek),
          ],
        ),

        // Bouton flottant pour accéder à la page d’ajout d’une nouvelle tâche
        floatingActionButton: FloatingActionButton(
          child: const Icon(Icons.add),
          onPressed: () {
            Navigator.pushNamed(context, 'Addtask');
          },
        ),
      ),
    );
  }
}
