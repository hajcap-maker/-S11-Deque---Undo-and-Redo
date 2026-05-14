# Sistema Undo/Redo con Deque propia

Proyecto desarrollado en Python para simular un sistema de edición con operaciones de **agregar acción**, **undo**, **redo**, **historial actual** y **estado actual**, usando una clase `Deque` implementada manualmente.

## Cumplimiento de requisitos

- Lenguaje: Python.
- Interfaz: gráfica con Tkinter.
- Estructura principal: clase `Deque` propia.
- La lógica principal no usa `collections.deque` ni una pila/lista directa como sustituto.
- La clase `Deque` encapsula internamente el almacenamiento.
- La clase `UndoRedoSystem` separa la lógica del sistema.
- La interfaz gráfica solo consume la lógica del sistema.
- Incluye validaciones para acciones vacías, undo sin acciones, redo sin acciones y limpieza de redo al registrar una nueva acción.
- Incluye pruebas mínimas con `unittest` y validaciones visibles mediante mensajes emergentes.

## Estructura del proyecto

```text
sistema_undo_redo_deque/
│
├── main.py
├── run_tests.py
├── requirements.txt
├── README.md
├── .gitignore
│
├── src/
│   ├── __init__.py
│   ├── deque_custom.py
│   ├── action_manager.py
│   └── ui_tkinter.py
│
├── tests/
│   ├── test_deque.py
│   └── test_undo_redo.py
│
└── docs/
    ├── descripcion_entregable.md
    ├── guion_video.md
    └── entregable.pdf
```

## Requisitos

- Python 3.12 o superior recomendado.
- No requiere base de datos.
- No requiere frameworks web.
- No requiere librerías externas para ejecutar el sistema.

## Instalación y ejecución en Windows

1. Descomprima el archivo `.zip`.
2. Abra la carpeta del proyecto en Visual Studio Code.
3. Abra una terminal en la raíz del proyecto.
4. Verifique Python:

```powershell
python --version
```

Si `python` no funciona, pruebe:

```powershell
py --version
```

5. Ejecute la aplicación:

```powershell
python main.py
```

O también:

```powershell
py main.py
```

## Cómo probar manualmente la aplicación

1. Escriba una acción, por ejemplo: `Escribir título`.
2. Presione **Agregar acción**.
3. Agregue otra acción, por ejemplo: `Aplicar negrita`.
4. Presione **Undo**.
   - Debe quitarse la última acción activa.
   - La acción quitada debe aparecer como disponible para redo.
5. Presione **Redo**.
   - La acción debe regresar al historial activo.
6. Pruebe presionar **Undo** cuando ya no existan acciones.
   - El sistema debe mostrar un mensaje indicando que no hay acciones previas.
7. Pruebe presionar **Redo** cuando no existan acciones disponibles.
   - El sistema debe mostrar un mensaje indicando que no hay acciones disponibles.
8. Pruebe agregar una acción vacía.
   - El sistema debe mostrar una validación.

## Ejecutar pruebas automáticas

Desde la raíz del proyecto, ejecute:

```powershell
python run_tests.py
```

O:

```powershell
py run_tests.py
```

También puede ejecutar directamente `unittest`:

```powershell
python -m unittest discover tests
```

## Archivos principales

### `src/deque_custom.py`

Contiene la clase `Deque` con los métodos obligatorios:

- `add_front(item)`
- `add_rear(item)`
- `remove_front()`
- `remove_rear()`
- `is_empty()`
- `size()`

También incluye métodos de apoyo como `peek_front()`, `peek_rear()`, `clear()` y `to_list()` para facilitar la visualización y el control interno.

### `src/action_manager.py`

Contiene la clase principal `UndoRedoSystem`, que encapsula:

- historial de acciones;
- estado actual;
- lógica de undo;
- lógica de redo;
- validaciones del sistema.

### `src/ui_tkinter.py`

Contiene la interfaz gráfica. Esta clase no implementa la lógica principal; únicamente consume los métodos de `UndoRedoSystem`.

## Preparación del entregable académico

En la carpeta `docs/` se incluye un PDF base llamado `entregable.pdf`. Antes de entregar, debe completar manualmente:

- nombre del estudiante;
- enlace del video en Google Drive;
- enlace del repositorio público de GitHub.

El video debe tener permisos de lectura y una duración máxima de 3 minutos.


Resultado esperado de pruebas: `Ran 13 tests` y `OK`.
