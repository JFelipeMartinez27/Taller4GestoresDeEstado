# Taller 4 - Gestores de estado (To-Do Offline)

Este repositorio contiene un esqueleto inicial en Flutter para el Taller 4: una aplicación To-Do con
persistencia local (SQLite) y una cola de sincronización para modo offline-first.

Estado actual:
- Esqueleto de app Flutter en `lib/` con modelo, DB local, repositorio y UI básica.
- `pubspec.yaml` incluye dependencias: `flutter_riverpod`, `sqflite`, `path_provider`, `connectivity_plus`, `dio`, `uuid`.

Cómo ejecutar (Windows):

1. Asegúrate de tener Flutter instalado y en PATH.
2. Abre PowerShell en la carpeta del proyecto.
3. Ejecuta:

```powershell
flutter pub get
flutter run
```

Para generar APK de release:

```powershell
flutter clean; flutter pub get; flutter build apk --release
```

Qué hay en el código (resumen):
- `lib/models/task.dart`: modelo `Task` con mapeo a SQLite.
- `lib/data/local/db.dart`: helper para abrir la base de datos y tablas `tasks` y `queue_operations`.
- `lib/data/remote/api_client.dart`: cliente HTTP simulado (mock) para endpoints.
- `lib/repositories/task_repository.dart`: lógica para persistir localmente y encolar operaciones.
- `lib/state/task_controller.dart`: `StateNotifier` (Riverpod) que expone lista y acciones.
- `lib/ui/home_page.dart`: UI básica para listar, crear, completar y eliminar tareas.

Siguientes pasos recomendados (para completar el taller):
- Implementar un `SyncService` que use `connectivity_plus` para detectar conectividad y procesar la cola con backoff exponencial.
- Mejorar `ApiClient` a un cliente real que apunte a la API con endpoints esperados (GET/POST/PUT/DELETE `/tasks`).
- Añadir manejo de conflictos Last-Write-Wins comparando `updatedAt`.
- Tests unitarios para repositorio y controladores.

Si quieres, continúo implementando la sincronización automática, manejo de errores y pruebas.
