import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:todoapp/model/Task.dart';
import 'package:dart_date/dart_date.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../library/globals.dart' as globals;

/// Modèle de données central gérant les listes de tâches et leur état.
/// Cette classe :
/// - Étend [ChangeNotifier] pour notifier l’interface des changements.
/// - Gère deux listes : les tâches à faire (_todoTasks) et les tâches terminées (_doneTasks).
/// - Gère la persistance locale avec [SharedPreferences].

class TaskModel extends ChangeNotifier {
  /// Constructeur : initialise les données depuis le cache.
  TaskModel() {
    initState();
  }

  /// Initialisation du modèle : charge les tâches sauvegardées localement.
  void initState() {
    loadTasksFromCache();
  }

  /// Liste des tâches terminées.
  final List<Task> _doneTasks = [];

  /// Dictionnaire de listes de tâches classées par catégorie temporelle.
  final Map<String, List<Task>> _todoTasks = {
    globals.late: [],
    globals.today: [],
    globals.tomorrow: [],
    globals.thisWeek: [],
    globals.nextWeek: [],
    globals.thisMonth: [],
    globals.later: [],
  };

  /// Getters publics
  Map<String, List<Task>> get todoTasks => _todoTasks;
  List<Task> get doneTasks => _doneTasks;

  /// Ajoute une nouvelle tâche à la bonne catégorie selon sa date limite.
  void add(Task task) {
    print("id: ${task.id}");
    String key = guessTodayKeyFromDate(task.deadline);
    if (_todoTasks.containsKey(key)) {
      _todoTasks[key]!.add(task);
      notifyListeners();
    }
  }

  /// Retourne le nombre de tâches correspondant à une date donnée.
  int countTaskByDate(DateTime dateTime) {
    String key = guessTodayKeyFromDate(dateTime);
    if (_todoTasks.containsKey(key)) {
      return _todoTasks[key]!
          .where(
            (task) =>
        task.deadline.year == dateTime.year &&
            task.deadline.month == dateTime.month &&
            task.deadline.day == dateTime.day,
      )
          .length;
    }
    return 0;
  }

  /// Marque une tâche comme terminée et synchronise les données dans le cache.
  void markAsDone(String key, Task task) {
    _doneTasks.add(task);
    syncDoneTaskToCache(task);
    _todoTasks[key]!.removeWhere((element) => element.id == task.id);
    notifyListeners();
  }

  /// Coche une tâche (préparation avant passage en “done”).
  void markAsCheked(String key, int index) {
    _todoTasks[key]![index].status = true;
    notifyListeners();
  }

  /// Détermine la catégorie temporelle d’une tâche selon sa date limite.
  String guessTodayKeyFromDate(DateTime deadline) {
    if (deadline.isPast && !deadline.isToday) {
      return globals.late;
    } else if (deadline.isToday) {
      return globals.today;
    } else if (deadline.isTomorrow) {
      return globals.tomorrow;
    } else if (deadline.getWeek == DateTime.now().getWeek &&
        deadline.year == DateTime.now().year) {
      return globals.thisWeek;
    } else if (deadline.getWeek == DateTime.now().getWeek + 1 &&
        deadline.year == DateTime.now().year) {
      return globals.nextWeek;
    } else if (deadline.isThisMonth) {
      return globals.thisMonth;
    } else {
      return globals.later;
    }
  }

  /// Ajoute une nouvelle tâche dans le cache (todo).
  Future<void> addTaskToCache(Task task) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    List<Task> tasksList = [];

    // Récupérer la liste actuelle depuis le cache
    if (prefs.containsKey(globals.todoTaskKey)) {
      final String? data = prefs.getString(globals.todoTaskKey);
      List<dynamic> oldTasks = json.decode(data!);
      tasksList =
      List<Task>.from(oldTasks.map((element) => Task.fromJson(element)));
      print(tasksList);
    }

    // Ajouter la nouvelle tâche et sauvegarder
    tasksList.add(task);
    await prefs.setString(globals.todoTaskKey, json.encode(tasksList));
  }

  /// Charge toutes les tâches depuis le cache et les ajoute dans le modèle.
  Future<void> loadTasksFromCache() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    if (prefs.containsKey(globals.todoTaskKey)) {
      final String? data = prefs.getString(globals.todoTaskKey);
      List<dynamic> oldTasks = json.decode(data!);
      List<Task> tasksList =
      List<Task>.from(oldTasks.map((element) => Task.fromJson(element)));

      for (Task task in tasksList) {
        add(task);
        notifyListeners();
      }
    }
  }

  /// Synchronise les tâches terminées dans le cache
  /// et supprime celles déplacées depuis la liste "à faire".
  Future<void> syncDoneTaskToCache(Task task) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    // Récupérer et mettre à jour la liste des tâches "à faire"
    List<Task> tasksList = await getCacheValuesByKey(globals.todoTaskKey);
    tasksList.removeWhere((element) => element.id == task.id);
    await prefs.setString(globals.todoTaskKey, json.encode(tasksList));

    // Ajouter la tâche dans la liste "terminée"
    List<Task> doneList = await getCacheValuesByKey(globals.doneTaskKey);
    doneList.add(task);
    await prefs.setString(globals.doneTaskKey, json.encode(doneList));
  }

  /// Récupère les valeurs du cache selon la clé fournie (todo ou done).
  Future<List<Task>> getCacheValuesByKey(String key) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    if (prefs.containsKey(key)) {
      final String? data = prefs.getString(key);
      List<dynamic> oldTasks = json.decode(data!);
      return List<Task>.from(
        oldTasks.map((element) => Task.fromJson(element)),
      );
    }
    return [];
  }
}
