import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../model/Task.dart';
import '../provider/TaskModel.dart';

/// 🧩 Widget affichant la liste des tâches pour un onglet spécifique.
/// L’onglet est défini par la clé [tabkey] (ex: "today", "tomorrow", "later"...).
/// Chaque tâche est affichée avec son titre, sa date limite et une case à cocher
/// permettant de la marquer comme terminée.
class ListTasksByTabWidget extends StatelessWidget {
  final String tabkey;
  const ListTasksByTabWidget({super.key, required this.tabkey});

  @override
  Widget build(BuildContext context) {
    return Consumer<TaskModel>(
      builder: (context, model, child) {
        final tasks = model.todoTasks[tabkey]!;
        if (model.todoTasks[tabkey]!.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Text(
                "Aucune tâche dans cette catégorie",
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            ),
          );
        }

        return Padding(
          padding: const EdgeInsets.all(8.0),

          child: ListView.builder(
            itemCount: tasks.length,
            itemBuilder: (BuildContext context, int index) {
              final task = tasks[index];

              return Padding(
                padding: const EdgeInsets.only(top: 8.0),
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
                          // Copie locale de la tâche
                          Task tempTask = task;
                          // Mise à jour de l’état local (coché)
                          model.markAsCheked(tabkey, index);
                          // Après 1 seconde → tâche déplacée dans la liste des tâches terminées
                          Future.delayed(
                            const Duration(seconds: 1),
                            () => model.markAsDone(tabkey, tempTask),
                          );
                        }
                      },
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
