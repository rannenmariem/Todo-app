import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todoapp/library/globals.dart' as globals;
import '../provider/TaskModel.dart';

/// Widget responsable de l’affichage de **toutes les tâches**
/// réparties par catégories : Aujourd’hui, Demain, etc.
/// Chaque catégorie n’est affichée que si elle contient au moins une tâche.
class ListAllTasksWidget extends StatelessWidget {
  const ListAllTasksWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<TaskModel>(
      builder: (context, model, child) {
        if (model.todoTasks.values.every((tasks) => tasks.isEmpty)) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Text(
                "Aucune tâche à afficher",
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            ),
          );
        }

        return ListView.builder(
          // Nombre total de catégories (today, tomorrow, later...)
          itemCount: model.todoTasks.length,
          itemBuilder: (BuildContext context, int index) {
            // Clé représentant la catégorie actuelle
            String key = model.todoTasks.keys.elementAt(index);
            // Si aucune tâche dans la catégorie → on ne l’affiche pas
            if (model.todoTasks[key]!.isEmpty) return const SizedBox.shrink();

            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Titre de la catégorie (ex: "Aujourd’hui", "Demain", ...)
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      globals.taskCategoryNames[key]!,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ),

                  // Liste des tâches de cette catégorie
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const ScrollPhysics(),
                    itemCount: model.todoTasks[key]!.length,
                    itemBuilder: (BuildContext context, int index) {
                      final task = model.todoTasks[key]![index];

                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4.0),
                        child: Container(
                          decoration: BoxDecoration(
                            color: const Color(0xFFE2E2E2),
                            border: Border.all(color: const Color(0xFFE2E2E2)),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: ListTile(
                            contentPadding: EdgeInsets.zero,
                            title: Text(task.title),
                            subtitle: Text(task.deadline.toString()),
                            leading: Checkbox(
                              value: task.status,
                              onChanged: (bool? isChecked) {
                                if (isChecked!) {
                                  // Marque temporairement comme cochée
                                  model.markAsCheked(key, index);
                                  // Puis après 1s, déplace dans la liste des tâches terminées
                                  Future.delayed(
                                    const Duration(seconds: 1),
                                    () => model.markAsDone(key, task),
                                  );
                                }
                              },
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
