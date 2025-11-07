import 'package:uuid/uuid.dart';

/// Représente une tâche dans l’application.
/// Ce modèle est utilisé à la fois :
/// - pour l’affichage dans l’interface utilisateur
/// - pour la persistance locale via [SharedPreferences]
/// - pour les conversions en JSON (sauvegarde / récupération)

class Task {
  /// Identifiant unique généré automatiquement (UUID v1).
  String id = const Uuid().v1();

  /// Titre de la tâche.
  String title;

  /// Statut de la tâche (`true` si terminée).
  bool status;

  /// Description facultative de la tâche.
  String description;

  /// Date limite.
  DateTime deadline;

  /// Constructeur principal.
  Task(this.title, this.status, this.description, this.deadline);

  /// Convertit une instance de [Task] en format JSON.
  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "title": title,
      "status": status,
      "description": description,
      "deadline": deadline.toIso8601String(),
    };
  }

  /// Crée une instance de [Task] à partir d’un objet JSON.
  Task.fromJson(Map<String, dynamic> json)
      : id = json['id'],
        title = json['title'],
        status = json['status'],
        description = json['description'],
        deadline = DateTime.tryParse(json['deadline'])!;
}
