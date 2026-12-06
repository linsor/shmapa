# Tasks: Add Slime Enemy Walker (Right-to-Left)

- [x] 1. Создать `res://scenes/enemies/slime.gd` (`class_name Slime`, `extends CharacterBody2D`): `@export var base_speed: float = 60.0`, `const DESPAWN_X: float = -200.0`, движение `velocity = Vector2(-(GameManager.world_speed + base_speed), 0.0)`, `move_and_slide()`, `queue_free()` при `global_position.x < DESPAWN_X`.
- [x] 2. Создать сцену `res://scenes/enemies/slime.tscn` согласно `design.md`: `CharacterBody2D` (layer 3 `Enemies`, mask 0), `Shadow` (овал `72x16` в `(0, 0)`), `Visual` (зелёный `ColorRect` `72x62` в `(-36, -62)`), `CollisionShape2D` (`64x20` в `(0, -7)`).
- [x] 3. Добавить `ext_resource` и инстанс `Slime01` (`Slime`) в `main.tscn` внутри `Entities` с `position = Vector2(1500, 700)`.
- [x] 4. Проверить через `godot --headless --quit` отсутствие ошибок парсинга.
- [x] 5. Запустить `main.tscn` и убедиться: слизень идёт справа налево без смены `Y`, проходит сквозь игрока, удаляется за левым краем; Y-сортировка корректна.
