# Box ssjj — Boxing
*Box ssjj — Boxing** es un juego de boxeo desarrollado con Godot 4. Incluye combates 3D con IA, movimiento dentro del ring, diferentes tipos de golpes, guardia, esquivas, fatiga, estadísticas de combate y una interfaz de retransmisión.
El juego abre en el menú principal. Desde allí se puede iniciar una **quick fight** entre **Alonso** y **Alex Volkov**.
## Características
- Combates 3D con cámara dinámica y entorno de ring
- IA con estilos y comportamiento adaptativo
- Jab, cross, ganchos y uppercuts
- Golpes al cuerpo y a la cabeza
- Guardia, esquiva, agachada, movimientos laterales y pivotes
- Fatiga, resistencia y recuperación
- Gestión de salud y control de rounds
- Knockdowns y decisiones de resultado
- Datos configurables para cada boxeador
- Soporte de teclado, ratón y mando
- Exportación web mediante el preset incluido
## Requisitos
- [Godot Engine 4.7](https://godotengine.org/download/) o una versión compatible
- Renderer de Compatibilidad
- Opcional: navegador moderno para la versión web
El proyecto usa el archivo principal `project.godot`.
## Cómo ejecutar
### Desde el editor
1. Instala Godot Engine 4.
2. Abre Godot y selecciona **Importar**.
3. Selecciona el archivo `project.godot` de este repositorio.
4. Pulsa **Ejecutar proyecto** o usa `F6`.
La escena inicial es `res://scenes/menus/main_menu.tscn`.
### Desde la línea de comandos
Linux y macOS:
```bash
godot --path . --editor
godot --path .
```
Windows, sustituyendo la ruta del ejecutable:
```powershell
& "C:\Ruta\A\Godot.exe" --path .
```
## Controles
### Teclado y ratón
| Acción | Control |
|---|---|
| Avanzar | `W` |
| Retroceder | `S` |
| Moverse a la izquierda | `A` |
| Moverse a la derecha | `D` |
| Jab | `J` o clic izquierdo |
| Cross | `K` o clic derecho |
| Gancho izquierdo | `U` |
| Gancho derecho | `I` |
| Uppercut izquierdo | `O` |
| Uppercut derecho | `L` |
| Guardia | `Shift izquierdo` |
| Golpe al cuerpo | `Ctrl izquierdo` |
| Esquivar a la izquierda | `Q` |
| Esquivar a la derecha | `E` |
| Agacharse | `Espacio` |
| Movimiento de weave | `C` |
| Pivotar a la izquierda | `Z` |
| Pivotar a la derecha | `X` |
| Levantarse | `Espacio` |
| Pausar | `Escape` |
| Reiniciar después del final | `R` |
| Mostrar depuración | `F3` |
El proyecto también instala automáticamente asignaciones para mandos compatibles. El movimiento usa el stick izquierdo y los ataques se asignan a los botones principales y cruceta.
## Combate
El modo Quick Fight configura a Alonso como jugador y a Alex Volkov como rival. Cada boxeador tiene atributos individuales, incluyendo:
- Salud y resistencia
- Potencia y defensa
- Velocidad y movilidad
- Recuperación
- Potencia y coste de cada tipo de golpe
- Tiempo de recuperación entre ataques
- Estilo de IA del rival
Las escenas de combate están en `boxing/`, con el anillo, el director de pelea, la IA, la cámara, el HUD y el sistema de combate separados por módulos.
## Exportar como web
El repositorio incluye un preset de exportación llamado **Web** en `export_presets.cfg`.
Desde Godot:
1. Abre **Proyecto > Exportar**.
2. Selecciona el preset **Web**.
3. Pulsa **Exportar proyecto**.
4. Sirve la carpeta generada mediante un servidor HTTP local.
Ejemplo con Python:
```bash
cd export_web
python3 -m http.server 8080
```
Después abre `http://localhost:8080`.
## Pruebas
Las pruebas se encuentran en `boxing/tests/`. Algunas pueden ejecutarse en modo headless:
```bash
godot --headless --path . --script boxing/tests/contracts_test.gd
godot --headless --path . --script boxing/tests/bootstrap_test.gd
godot --headless --path . --script boxing/tests/combat_test.gd
godot --headless --path . --script boxing/tests/fight_e2e.gd
```
La prueba `fight_e2e` ejecuta un combate real y genera un informe JSON en `boxing/tests/fight_e2e.json`.
## Estructura del proyecto
```text
.
├── assets/                 Recursos 2D y escenas antiguas
├── boxing/
│   ├── ai/                 Cerebro y estilos de IA
│   ├── arena/              Ring, cámara y entorno
│   ├── characters/         Rig y modelo de los boxeadores
│   ├── combat/             Estado, daño, fatiga y contacto
│   ├── managers/           Director de pelea, entradas y sonido
│   ├── tests/              Pruebas unitarias y de combate
│   ├── tools/              Herramientas de importación y diagnóstico
│   └── ui/                 HUD y panel de esquina
├── docs/                   Documentación técnica y notas de cambios
├── resources/boxers/       Perfiles de los luchadores
├── scenes/
│   ├── menus/              Menú principal y selección
│   ├── arena/              Escenas de arena
│   └── ui/                 Interfaces adicionales
├── scripts/
│   ├── boxer/              Datos de boxeadores
│   ├── fighter/            Lógica de personajes
│   ├── managers/           Estado global, rounds y transición
│   ├── menus/              Navegación de menú
│   └── ui/                 Componentes de interfaz
├── project.godot           Configuración principal
└── export_presets.cfg      Presets de exportación
```
## Estado del proyecto
El flujo visible actual incluye el menú principal y el Quick Fight 3D. Opciones como carrera, entrenamiento y roster aparecen como elementos deshabilitados o en desarrollo en el menú.

## Entrega Calificación 4

- **Integrantes:** Luis Duran, Arhon Espinoza, Vicente Cayuqueo.
- **Versión de Godot:** 4.7 (compatible con 4.3 o superior).
- **Qué hizo cada integrante:** ver `CREDITOS.md`.

### Opciones y guardado
- Menú principal → Opciones: sliders separados de Música y SFX. La configuración se guarda en `user://settings.cfg` y se aplica al iniciar el juego.
- Opciones también muestra los controles del juego.

### Puntaje y récord
- El jugador suma 10 puntos por cada golpe limpio (no bloqueado) según su daño.
- Al terminar la pelea se muestra el puntaje y el récord. El récord se guarda en `user://settings.cfg` y se conserva al cerrar el juego.

### Problemas conocidos
- Solo hay una pelea (Alonso vs Alex Volkov); no hay niveles ni oleadas adicionales en el modo rápido.
- Los estilos de IA son variantes del mismo boxeador, no tipos de enemigo distintos.
- La pantalla de Opciones se probó solo en el editor de Godot; falta verificarla en el ejecutable exportado.

### Combo de puntaje (elemento extra)
- Cada golpe limpio seguido del jugador sube un multiplicador: x2 a partir de 3 golpes y x3 a partir de 6.
- El combo se corta cuando el rival conecta un golpe limpio.
- La pantalla de resultado muestra el combo máximo de la pelea.
