import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:todoapp/library/globals.dart' as globals;
import 'package:todoapp/model/Task.dart';
import '../provider/TaskModel.dart';

/// Vue d’ajout d’une nouvelle tâche.
/// Cette page permet à l’utilisateur de :
/// sélectionner une date à l’aide du `TableCalendar`.
/// saisir un titre et une description.
/// Lors de la validation, la tâche est ajoutée au modèle et sauvegardée en cache.

class Addtasksview extends StatefulWidget {
  const Addtasksview({super.key});

  @override
  State<Addtasksview> createState() => _AddtasksviewState();
}

class _AddtasksviewState extends State<Addtasksview> {
  /// Date actuellement sélectionnée dans le calendrier.
  DateTime _selectedDay = DateTime.now();

  /// Jour affiché au centre du calendrier.
  DateTime _focusedDay = DateTime.now();

  /// Clé du formulaire pour la validation.
  final _formKey = GlobalKey<FormState>();

  /// Contrôleurs des champs texte.
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Consumer<TaskModel>(
      builder: (context, model, child) {
        return Scaffold(
          appBar: AppBar(title: const Text("Add new task")),

          // Contenu principal de la page
          body: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Column(
                  children: <Widget>[
                    /// Sélecteur de date : affichage hebdomadaire avec TableCalendar.
                    TableCalendar(
                      calendarFormat: CalendarFormat.week,
                      firstDay: DateTime.utc(1963, 1, 1),
                      lastDay: DateTime.utc(2050, 12, 31),
                      focusedDay: _focusedDay,
                      selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                      onDaySelected: (selectedDay, focusedDay) {
                        setState(() {
                          _selectedDay = selectedDay;
                          _focusedDay = focusedDay;
                        });
                      },
                      onPageChanged: (focusedDay) {
                        _focusedDay = focusedDay;
                      },

                      /// Personnalisation des cellules du calendrier
                      calendarBuilders: CalendarBuilders(
                        markerBuilder: (context, datetime, events) {
                          int taskCount = model.countTaskByDate(datetime);
                          return taskCount > 0
                              ? Container(
                            width: 20,
                            height: 15,
                            decoration: BoxDecoration(
                              color: globals.primaries[taskCount],
                              borderRadius: BorderRadius.circular(4.0),
                            ),
                            child: Center(
                              child: Text(
                                taskCount.toString(),
                                style: const TextStyle(color: Colors.white),
                              ),
                            ),
                          )
                              : const SizedBox.shrink();
                        },
                        selectedBuilder: (context, date, _) {
                          return Container(
                            decoration: BoxDecoration(
                              color: Colors.blue,
                              borderRadius: BorderRadius.circular(4.0),
                            ),
                            margin: const EdgeInsets.symmetric(
                              vertical: 4.0,
                              horizontal: 10.0,
                            ),
                            child: Center(
                              child: Text(
                                date.day.toString(),
                                style: const TextStyle(color: Colors.white),
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                    /// 🏷Champ de saisie du titre de la tâche
                    Padding(
                      padding: const EdgeInsets.only(top: 12.0),
                      child: TextFormField(
                        controller: _titleController,
                        maxLength: 100,
                        decoration: _inputDecoration("Enter task title"),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter some text';
                          }
                          return null;
                        },
                      ),
                    ),

                    /// Champ de saisie de la description (optionnelle)
                    Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: TextFormField(
                        controller: _descriptionController,
                        maxLength: 500,
                        maxLines: 6,
                        minLines: 3,
                        decoration:
                        _inputDecoration("Enter task description (optional)"),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          /// Bouton flottant pour enregistrer la tâche
          floatingActionButton: FloatingActionButton(
            child: const Icon(Icons.done),
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                // Création d’un nouvel objet Task
                final newTask = Task(
                  _titleController.text,
                  false,
                  _descriptionController.text,
                  _focusedDay,
                );

                // Sauvegarde via le provider
                model.add(newTask);
                model.addTaskToCache(newTask);

                // Confirmation visuelle
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Task saved...')),
                );

                // Retour à la liste
                Navigator.pushReplacementNamed(context, 'listTasks');
              }
            },
          ),
        );
      },
    );
  }

  /// Définition du style commun des champs de texte.
  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(5.0),
        borderSide: const BorderSide(color: Colors.blue, width: 2.0),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(5.0),
        borderSide: const BorderSide(color: Colors.blue, width: 2.0),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(5.0),
        borderSide: const BorderSide(color: Colors.red, width: 2.0),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(5.0),
        borderSide: const BorderSide(color: Colors.red, width: 2.0),
      ),
    );
  }

  @override
  void dispose() {
    _descriptionController.dispose();
    _titleController.dispose();
    super.dispose();
  }
}
