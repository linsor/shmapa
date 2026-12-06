# Tasks: Setup World Scrolling & 2.5D Player Movement

- [x] 1. Настроить `project.godot`: окно `1920x1080`, слои физики (`Boundaries`, `Player`, `Enemies`, `Projectiles`) и Input Map (`move_up`, `move_down`, `move_left`, `move_right` на WASD + стрелки, `shoot` на ЛКМ / Space).
- [x] 2. Создать `res://autoloads/event_bus.gd` и `res://autoloads/game_manager.gd` (`@export var world_speed: float = 300.0`), зарегистрировать оба в Autoload.
- [x] 3. Создать сцену `res://scenes/player/player.tscn` и скрипт `res://scenes/player/player.gd` согласно `design.md` и правилам типизации из `project.md`.
- [x] 4. Создать сцену `res://scenes/main/main.tscn` (назначить главной сценой) с `Parallax2D` фоном, границами `PlayableBounds` и контейнером `Entities` (`y_sort_enabled = true`), поместить внутрь `Player`.
- [x] 5. Выполнить проверку парсинга через `godot --headless --quit` и убедиться в отсутствии ошибок.