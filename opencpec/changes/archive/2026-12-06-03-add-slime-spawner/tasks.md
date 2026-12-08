# Tasks: Add Slime Spawner

- [x] 1. Создать `res://scenes/enemies/slime_spawner.gd` (`class_name SlimeSpawner`, `extends Node`) с константами `SPAWN_X = 2020.0`, `MIN_INTERVAL = 1.5`, `MAX_INTERVAL = 3.0`, `MIN_SPAWN_Y = 350.0`, `MAX_SPAWN_Y = 960.0`, `MAX_ACTIVE_SLIMES = 8`, экспортами `slime_scene: PackedScene`, `entities: Node2D` и логикой из `design.md`.
- [x] 2. Реализовать `_try_spawn()`: проверка лимита по `child is Slime`, `instantiate()`, случайный `Y`, `entities.add_child()`; при `null`-экспортах — `push_error` без падения.
- [x] 3. В `main.tscn` добавить узел `SlimeSpawner` (`Node`) с дочерним `Timer` (`one_shot = true`), назначить `slime_scene` и `entities = NodePath("../Entities")`.
- [x] 4. Обновить `opencpec/specs/enemies/spec.md`: добавить требование о спавне (интервал, позиция, полоса Y, лимит).
- [x] 5. Проверить через `godot --headless --quit` отсутствие ошибок парсинга и `push_error`.
- [x] 6. Запустить `main.tscn`: слизни появляются справа каждые 1.5–3.0 с на случайном `Y`, не более 8 одновременно, корректно удаляются за левым краем и не ломают Y-сортировку.
