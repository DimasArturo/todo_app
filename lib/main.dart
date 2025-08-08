// Importamos las librerías necesarias
import 'package:flutter/material.dart'; // Widgets y UI
import 'package:provider/provider.dart'; // Manejo de estado con Provider
import 'providers/task_provider.dart'; // Lógica y datos de las tareas
import 'screens/home_screen.dart'; // Pantalla principal de la app

// Función principal de la app
void main() async {
  // Necesario para usar código async antes de runApp()
  WidgetsFlutterBinding.ensureInitialized();

  // Creamos una instancia del proveedor de tareas
  final taskProvider = TaskProvider();

  // Cargamos las tareas guardadas en memoria antes de iniciar la app
  await taskProvider.loadTasks();

  // Iniciamos la app envolviendo MyApp con ChangeNotifierProvider
  // Esto permite que toda la app pueda acceder a TaskProvider
  runApp(
    ChangeNotifierProvider.value(
      value: taskProvider, // Proveedor ya inicializado con tareas cargadas
      child: MyApp(), // Nuestra app principal
    ),
  );
}

// Widget principal de la app
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Quita la etiqueta de debug
      title: 'To-Do App', // Título de la app
      theme: ThemeData(
        primarySwatch: Colors.blue, // Cambia el color principal
        scaffoldBackgroundColor: Colors.grey[100], // Fondo de toda la app
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.deepPurple, // Fondo del AppBar
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      home: HomeScreen(), // Pantalla inicial
    );
  }
}
