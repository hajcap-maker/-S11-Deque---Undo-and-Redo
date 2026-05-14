# Manual de ejecución y pruebas

## 1. Ejecutar el proyecto

1. Descomprimir el archivo ZIP.
2. Abrir la carpeta `sistema_undo_redo_deque` en Visual Studio Code.
3. Abrir una terminal en la raíz del proyecto.
4. Verificar Python:

```powershell
python --version
```

Si no funciona, usar:

```powershell
py --version
```

5. Iniciar el sistema:

```powershell
python main.py
```

O:

```powershell
py main.py
```

También se puede ejecutar con doble clic en:

```text
iniciar.bat
```

## 2. Pruebas manuales obligatorias

### Prueba 1: Registrar acciones

1. Escribir `Escribir título`.
2. Presionar **Agregar acción**.
3. Escribir `Aplicar negrita`.
4. Presionar **Agregar acción**.

Resultado esperado:
- El historial activo muestra las dos acciones.
- El estado actual muestra `Aplicar negrita`.

### Prueba 2: Undo

1. Presionar **Undo**.

Resultado esperado:
- Se quita la última acción activa.
- `Aplicar negrita` aparece disponible para redo.
- El estado actual cambia a `Escribir título`.

### Prueba 3: Redo

1. Presionar **Redo**.

Resultado esperado:
- `Aplicar negrita` vuelve al historial activo.
- El estado actual vuelve a ser `Aplicar negrita`.

### Prueba 4: Undo sin acciones

1. Presionar **Undo** varias veces hasta vaciar el historial.
2. Presionar **Undo** una vez más.

Resultado esperado:
- El sistema muestra un mensaje emergente: `No hay acciones previas para deshacer.`
- El estado actual muestra `Sin acciones registradas`.

### Prueba 5: Redo sin acciones

1. Cuando no haya acciones disponibles para redo, presionar **Redo**.

Resultado esperado:
- El sistema muestra un mensaje emergente: `No hay acciones disponibles para rehacer.`

### Prueba 6: Acción vacía

1. Dejar el campo vacío.
2. Presionar **Agregar acción**.

Resultado esperado:
- El sistema muestra un mensaje emergente: `La accion no puede estar vacia.`

### Prueba 7: Limpieza de redo

1. Agregar `Acción 1`.
2. Agregar `Acción 2`.
3. Presionar **Undo**.
4. Agregar `Acción 3`.

Resultado esperado:
- `Acción 2` desaparece de las acciones disponibles para redo.
- El historial queda consistente con `Acción 1` y `Acción 3`.

## 3. Pruebas automáticas

Ejecutar:

```powershell
python run_tests.py
```

O:

```powershell
py run_tests.py
```

También se puede ejecutar:

```powershell
python -m unittest discover tests
```

Resultado esperado:

```text
Ran 13 tests
OK
```

También se puede ejecutar con doble clic en:

```text
probar.bat
```

## 4. Correcciones aplicadas

- Se agregó mensaje emergente cuando se presiona **Undo** sin acciones previas.
- Se agregó mensaje emergente cuando se presiona **Redo** sin acciones disponibles.
- Se mantuvo la validación emergente para acciones vacías.
- Se ordenó la visualización de redo para mostrar primero la próxima acción que será rehecha.
- Se agregó una prueba automática para validar varios undo y redo consecutivos.
