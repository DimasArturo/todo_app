// Importamos las librerías necesarias
import 'package:flutter/material.dart'; // Widgets y UI de Flutter
import 'package:provider/provider.dart'; // Para manejar el estado global
import '../providers/task_provider.dart'; // Nuestro proveedor de tareas

// Este widget es un campo de texto + botón para agregar tareas
class TaskInput extends StatefulWidget {
  @override
  _TaskInputState createState() => _TaskInputState(); // Crea el estado
}

// Estado del widget TaskInput (porque necesitamos guardar lo que escribe el usuario)
class _TaskInputState extends State<TaskInput> {
  // Controlador para leer y limpiar el campo de texto
  final _controller = TextEditingController();

  // Función que se ejecuta al presionar el botón "Agregar"
  void _submit() {
    // Solo agrega si el campo NO está vacío
    if (_controller.text.isNotEmpty) {
      // Usamos Provider para llamar a addTask en TaskProvider
      // listen: false -> No necesitamos reconstruir este widget cuando cambie la lista
      Provider.of<TaskProvider>(
        context,
        listen: false,
      ).addTask(_controller.text);

      // Limpiamos el campo después de agregar la tarea
      _controller.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8), // Margen alrededor del input y botón
      child: Row(
        children: [
          // El campo de texto ocupa el espacio disponible
          Expanded(
            child: TextField(
              controller: _controller, // Conecta el TextField al controlador
              decoration: InputDecoration(
                labelText: 'Nueva tarea',
              ), // Placeholder
            ),
          ),
          // Botón con ícono "+" que ejecuta _submit
          IconButton(icon: Icon(Icons.add), onPressed: _submit),
        ],
      ),
    );
  }
}
