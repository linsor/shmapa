# Technical Design: Slime Enemy Walker

## Scene Tree: `res://scenes/enemies/slime.tscn`
- `Slime` (`CharacterBody2D`, `script = slime.gd`, collision layer = 3 `Enemies`, collision mask = 0)
  - `Shadow` (`Polygon2D` или `ColorRect`, тёмный полупрозрачный овал в `(0, 0)`, размер ~`72x16`) — точка отсчёта глубины (ноги).
  - `Visual` (`ColorRect`, приземистое тело слизня `72x62`, `position = Vector2(-36, -62)`, зелёный плейсхолдер, например `Color(0.35, 0.75, 0.3, 1)`) — тело моба.
  - `CollisionShape2D` (`RectangleShape2D`, размер `64x20`, `position = Vector2(0, -7)`) — узкий хитбокс у ног под будущие стрелы/урон.

Точка `position` узла — на уровне земли (у ног), как у игрока. Маска 0 означает, что слизень ни с чем не сталкивается физически и свободно проходит сквозь игрока. Спрайтов/анимаций пока нет — форма тела обозначается только `ColorRect`.

## Movement Logic (`slime.gd`)
- `class_name Slime`, `extends CharacterBody2D`.
- `@export var base_speed: float = 60.0` — собственная скорость шага навстречу игроку.
- `const DESPAWN_X: float = -200.0`.
- В `_physics_process(_delta: float) -> void`:
  - `velocity = Vector2(-(GameManager.world_speed + base_speed), 0.0)`
  - `move_and_slide()`
  - если `global_position.x < DESPAWN_X`: `queue_free()`.
- По `Y` слизень не двигается (`velocity.y = 0`, гравитации нет) — сохраняет выбранную полосу дороги.

Итоговая скорость влево при `world_speed = 300` и `base_speed = 60` — `360 px/s`, то есть слизень визуально «идёт» по прокручиваемой дороге, а не приклеен к фону.

## Placement in `res://scenes/main/main.tscn`
- Добавить `ext_resource` на `res://scenes/enemies/slime.tscn`.
- Внутри узла `Entities` (уже `y_sort_enabled = true`) создать инстанс:
  - `Slime01` (`Slime`), `position = Vector2(1500, 700)`.
- Позиция по `Y` — в пределах дороги (`570..975`), чтобы слизень шёл по полотну.

## Порядок блоков скрипта
Соблюдать `opencpec/project.md`: `class_name`/`extends` → `signal` → `enum`/`const` → `@export` → переменные → `@onready` → встроенные методы → публичные/приватные методы. Все переменные, аргументы и возвращаемые значения типизированы.

## Acceptance / Verification
- `godot --headless --quit` завершается без ошибок парсинга и без ошибок в выводе.
- При запуске `main.tscn` слизень стартует справа, движется горизонтально влево, не меняя `Y`, и исчезает после ухода за левый край (`x < -200`).
- Слизня можно перекрыть игроком — столкновения нет.
- При пересечении по глубине порядок отрисовки игрока и слизня определяется их `Y` (оба внутри `Entities`).
