// Esta clase representa una tarea de la lista
class Task {
  // ID único de la tarea (lo usamos para identificarla)
  String id;
  // El título o nombre de la tarea
  String title;
  // Indica si la tarea está completada o no (true/false)
  bool isCompleted;

  // Constructor para crear una nueva tarea
  // 'required' significa que id y title son obligatorios al crearla
  // isCompleted es opcional y por defecto está en false
  Task({required this.id, required this.title, this.isCompleted = false});

  // Convierte la tarea a un mapa (Map) para poder guardarla
  // Esto se usa cuando queremos guardar datos en memoria o en un archivo
  Map<String, dynamic> toMap() {
    return {'id': id, 'title': title, 'isCompleted': isCompleted};
  }

  // Método especial (factory) para crear una tarea a partir de un mapa
  // Esto se usa cuando recuperamos datos guardados y queremos volverlos objetos Task
  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      id: map['id'], // Recupera el ID guardado
      title: map['title'], // Recupera el título guardado
      isCompleted: map['isCompleted'], // Recupera el estado de completado
    );
  }
}
