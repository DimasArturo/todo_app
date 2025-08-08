// Importamos las librerías necesarias
import 'package:flutter/material.dart'; // Widgets y diseño
import 'package:provider/provider.dart'; // Manejo de estado con Provider
import '../models/task.dart'; // Modelo de datos Task
import '../providers/task_provider.dart'; // Lógica para manejar las tareas

// Este widget representa UNA sola tarea en la lista
class TaskItem extends StatelessWidget {
  final Task task; // Recibe la tarea que debe mostrar

  // Constructor que pide obligatoriamente la tarea
  const TaskItem({required this.task});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      // Título de la tarea
      title: Text(
        task.title, // Texto de la tarea
        style: TextStyle(
          // Si la tarea está completada, tachar el texto
          decoration: task.isCompleted
              ? TextDecoration.lineThrough
              : TextDecoration.none,
        ),
      ),

      // Checkbox para marcar la tarea como completada o no
      leading: Checkbox(
        value: task.isCompleted, // Estado actual (true o false)
        onChanged: (_) {
          // Cambia el estado de la tarea usando Provider
          Provider.of<TaskProvider>(context, listen: false).toggleTask(task.id);
        },
      ),

      // Botón para eliminar la tarea
      trailing: IconButton(
        icon: Icon(Icons.delete, color: Colors.red), // Ícono de papelera rojo
        onPressed: () {
          // Elimina la tarea usando Provider
          Provider.of<TaskProvider>(context, listen: false).deleteTask(task.id);
        },
      ),
    );
  }
}
