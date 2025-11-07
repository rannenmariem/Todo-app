// Fichier contenant les constantes globales de l’application ToDoApp.

import 'package:flutter/material.dart';

/// Liste de couleurs utilisée pour indiquer la densité
/// des tâches dans le calendrier (du vert → rouge).
const List<MaterialColor> primaries = <MaterialColor>[
  Colors.green,
  Colors.lightGreen,
  Colors.lime,
  Colors.yellow,
  Colors.amber,
  Colors.orange,
  Colors.deepOrange,
  Colors.red,
];

/// Clés des différentes catégories de tâches.
const late = 'Late';
const today = 'Today';
const tomorrow = 'Tomorrow';
const thisWeek = 'This week';
const nextWeek = 'Next week';
const thisMonth = 'This month';
const later = 'Later';

/// Libellés associés à chaque catégorie de tâche.
/// Ces valeurs sont utilisées pour l’affichage dans l’interface.
const Map<String, String> taskCategoryNames = {
  late: 'Late',
  today: 'Today',
  tomorrow: 'Tomorrow',
  thisWeek: 'This Week',
  nextWeek: 'Next Week',
  thisMonth: 'This Month',
  later: 'Later',
};

/// Clés utilisées pour stocker les données localement dans [SharedPreferences].
const todoTaskKey = "todo_Tasks";
const doneTaskKey = "done_Tasks";
