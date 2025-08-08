// Importar librerías necesarias
import 'package:lottie/lottie.dart';
import 'package:flutter/material.dart'; // Widgets y diseño
import 'package:provider/provider.dart'; // Manejo de estado con Provider
import '../providers/task_provider.dart'; // Nuestro controlador de tareas
import '../widgets/task_item.dart'; // Widget que muestra una tarea
import '../widgets/task_input.dart'; // Widget para escribir y agregar tarea

// Pantalla principal de la app
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key}); // Constructor con clave opcional

  @override
  Widget build(BuildContext context) {
    // Obtenemos la instancia de TaskProvider para acceder a la lista de tareas
    // Provider.of<TaskProvider>(context) nos permite leer y escuchar cambios
    final taskProvider = Provider.of<TaskProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("To-Do App by <DimasLopez>"),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10, top: 5),
            child: SizedBox(
              width: 110, // Ajusta tamaño horizontal
              height: 200, // Ajusta tamaño vertical
              child: Lottie.asset(
                'assets/cat.json',
                fit: BoxFit.contain,
              ), //animacion json del gatito jeje
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Widget que tiene el campo de texto + botón para agregar tarea
          TaskInput(),

          // Expanded ocupa todo el espacio disponible debajo del input
          Expanded(
            // Lista que se construye automáticamente según el número de tareas
            child: ListView.builder(
              itemCount: taskProvider.tasks.length, // Cuántas tareas mostrar
              itemBuilder: (context, index) {
                // Por cada tarea, mostramos un widget TaskItem
                return TaskItem(task: taskProvider.tasks[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}
