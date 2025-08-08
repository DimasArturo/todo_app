// Librerías necesarias
import 'dart:convert'; // Para convertir datos a JSON y viceversa
import 'package:flutter/material.dart'; // Herramientas de Flutter
import 'package:shared_preferences/shared_preferences.dart'; // Guardar datos localmente
import '../models/task.dart'; // Nuestro modelo de tarea

// Clase que maneja la lista de tareas
// 'with ChangeNotifier' permite que la UI se actualice cuando los datos cambian
class TaskProvider with ChangeNotifier {
  // Lista privada donde se guardan las tareas
  List<Task> _tasks = [];

  // Getter para acceder a la lista de tareas desde fuera de esta clase
  List<Task> get tasks => _tasks;

  // Cargar las tareas guardadas desde la memoria del dispositivo
  Future<void> loadTasks() async {
    final prefs =
        await SharedPreferences.getInstance(); // Abrir acceso a memoria local
    final String? tasksString = prefs.getString(
      'tasks',
    ); // Leer cadena JSON guardada
    if (tasksString != null) {
      // Si hay datos guardados...
      final List decoded = jsonDecode(tasksString); // Convertir JSON a lista
      _tasks = decoded
          .map((t) => Task.fromMap(t))
          .toList(); // Convertir cada mapa a objeto Task
      notifyListeners(); // Avisar a la UI que hay cambios
    }
  }

  // Agregar una nueva tarea
  Future<void> addTask(String title) async {
    _tasks.add(
      Task(
        id: DateTime.now().toString(), // ID único basado en fecha/hora
        title: title,
      ),
    );
    await _saveTasks(); // Guardar la lista actualizada
  }

  // Marcar o desmarcar una tarea como completada
  Future<void> toggleTask(String id) async {
    final task = _tasks.firstWhere(
      (t) => t.id == id,
    ); // Buscar la tarea por su ID
    task.isCompleted = !task.isCompleted; // Cambiar el estado (true/false)
    await _saveTasks(); // Guardar los cambios
  }

  // Eliminar una tarea por ID
  Future<void> deleteTask(String id) async {
    _tasks.removeWhere((t) => t.id == id); // Quitar la tarea de la lista
    await _saveTasks(); // Guardar la lista sin esa tarea
  }

  // Guardar las tareas en memoria (privado porque no se usa fuera de aquí)
  Future<void> _saveTasks() async {
    final prefs =
        await SharedPreferences.getInstance(); // Acceder a memoria local
    final List encoded = _tasks
        .map((t) => t.toMap())
        .toList(); // Convertir tareas a lista de mapas
    await prefs.setString('tasks', jsonEncode(encoded)); // Guardar como JSON
    notifyListeners(); // Avisar a la UI que hay cambios
  }
}
