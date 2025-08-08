# To-Do App (Flutter)

---

## Características

* Agregar tareas
* Ver lista de tareas
* Marcar como completadas / no completadas
* Eliminar tareas
* Persistencia local con `SharedPreferences`
* Manejo de estado con `Provider`
* Animación **Lottie** en el AppBar (configurable)

---

## 🧱 Stack

* **Flutter** 3.x
* **Dart** 3.x
* **provider**
* **shared\_preferences**
* **lottie**

---

## 🗂️ Estructura de carpetas

```
lib/
 ├─ main.dart
 ├─ models/
 │   └─ task.dart
 ├─ providers/
 │   └─ task_provider.dart
 ├─ screens/
 │   └─ home_screen.dart
 └─ widgets/
     ├─ task_input.dart
     └─ task_item.dart

assets/
     └─ cat.json
```

---

## 📸 Captura de pantalla

![Captura de pantalla](screenshots/app.jpg)

---

## ⚙️ Instalación y ejecución

1. Clona el repo:

```bash
git clone https://github.com/DimasArturo/todo_app.git
cd todo_app
```

2. Dependencias:

```bash
flutter pub get
```

3. Corre la app en emulador o dispositivo:

```bash
flutter run
```

> **Tip:** Si cambiaste `pubspec.yaml` o assets, haz:
> `flutter clean && flutter pub get && flutter run`

---

## 🧩 Configuración de assets (Lottie)

En `pubspec.yaml`:

```yaml
flutter:
  uses-material-design: true
  assets:
    - assets/cat.json
---

## 📄 Licencia

MIT — úsalo, modifícalo y comparte ✌️

---

## 👤 Autor

Hecho por **DimasLopez** (y su gatito Julian 🐱).
