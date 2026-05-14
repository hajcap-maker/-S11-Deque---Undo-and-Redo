# Plan de implementación

## 1. Análisis del requerimiento

Se debe construir una aplicación en Python que simule un sistema de edición con operaciones de undo y redo. El requisito principal es implementar una clase `Deque` propia y utilizarla como estructura base del sistema.

## 2. Diseño de la solución

La solución se separa en tres responsabilidades principales:

1. `Deque`: estructura de datos implementada manualmente.
2. `UndoRedoSystem`: clase principal que maneja acciones, historial, estado actual, undo y redo.
3. `UndoRedoApp`: interfaz gráfica en Tkinter que consume la lógica del sistema.

## 3. Implementación de la clase Deque

La clase `Deque` se implementa usando una lista interna únicamente como almacenamiento encapsulado. La lógica externa no manipula esa lista directamente. Los métodos obligatorios son:

- `add_front(item)`
- `add_rear(item)`
- `remove_front()`
- `remove_rear()`
- `is_empty()`
- `size()`

## 4. Implementación de undo/redo

Se utilizan dos objetos `Deque`:

- historial activo de acciones;
- historial de acciones disponibles para redo.

Flujo aplicado:

- Al registrar una acción, se agrega al historial activo y se limpia redo.
- Al ejecutar undo, la última acción activa pasa al historial redo.
- Al ejecutar redo, la última acción deshecha vuelve al historial activo.

## 5. Implementación de interfaz

Se usa Tkinter para permitir:

- registrar una nueva acción;
- ejecutar undo;
- ejecutar redo;
- mostrar historial actual;
- mostrar estado actual del sistema.

## 6. Validaciones

Se implementan validaciones para:

- acciones vacías;
- undo sin acciones previas;
- redo sin acciones disponibles;
- limpieza de redo después de registrar una acción nueva;
- actualización correcta del estado actual.

## 7. Pruebas

Se agregan pruebas con `unittest` para validar:

- funcionamiento de `Deque`;
- comportamiento de undo;
- comportamiento de redo;
- casos límite.

## 8. Entregables incluidos

- Código fuente.
- Manual paso a paso en `README.md`.
- Pruebas mínimas.
- Documento base del entregable en `docs/entregable.pdf`.
- Guion sugerido para el video en `docs/guion_video.md`.
