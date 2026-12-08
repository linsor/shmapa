# Project Context: Side-Scroller

## Tech Stack
- **Engine**: Godot 4.7+ (2.5D, Forward+)
- **Language**: GDScript (строгая статическая типизация)
- **Viewport**: 1920x1080 (Stretch Mode: `canvas_items`, Aspect: `expand`)

## Coding Standards & Naming Conventions (GDScript)
Следовать официальному GDScript Style Guide со следующими обязательными правилами:
- **Типизация**: Обязательна для всех переменных, аргументов и возвращаемых значений функций (`var move_speed: float = 250.0`, `func take_damage(amount: int) -> void:`). Избегать `:=`, если тип неочевиден.
- **Именование**:
  - Файлы и папки: `snake_case` (`player.gd`, `basic_mob.tscn`).
  - Классы (`class_name`) и Узлы в дереве сцены: `PascalCase` (`Player`, `HurtBox`, `SpawnTimer`).
  - Переменные, функции, сигналы: `snake_case` (`max_health`, `on_mob_defeated`).
  - Приватные члены (только для внутреннего использования): префикс `_` (`_current_speed`, `_update_movement()`).
  - Константы и Enum: `CONSTANT_CASE` (`MAX_LANES`, `State.IDLE`).
  - Ссылки на дочерние узлы: `@onready var sprite: Sprite2D = $Sprite2D` (не использовать `$Node` напрямую внутри методов обработки кадров).
- **Порядок блоков в скрипте**:
  1. `class_name` и `extends`
  2. `signal`
  3. `enum` и `const`
  4. `@export` переменные
  5. Публичные и приватные переменные (`var`, `_var`)
  6. `@onready` переменные
  7. Встроенные методы (`_ready`, `_physics_process`, `_process`)
  8. Публичные методы и приватные методы (`_...`)

## Core Architecture (2.5D Perspective & Infinite Scroll)
- **Перспектива (Beat 'em up / 2.5D)**:
  - Камера смотрит на дорогу под углом сверху-сбоку.
  - Игрок свободно перемещается в пределах прямоугольной зоны в левой части экрана (`x` от `120` до `570`, `y` от `305` до `975`).
  - Корневой узел `Entities` (`Node2D`) в главной сцене имеет `y_sort_enabled = true`. Точка привязки (`position`) игрока, мобов и стрел находится на уровне земли (у ног персонажа / тени стрелы).
- **Движение мира и врагов**:
  - Фон и текстура дороги сдвигаются справа налево со скоростью `GameManager.world_speed` (имитация постоянного бега вперёд).
  - Мобы спавнятся за правым краем экрана (`x > 2000`) на случайном `Y` в пределах дороги и движутся влево.
- **Ассеты**: Исходные арт-файлы лежат в `res://assets/` (`backgraunds/forest.png`, `enemy/slime/slime.png`). Для спрайтов использовать `Sprite2D` с `TEXTURE_FILTER_NEAREST`.
- **Плейсхолдеры**: Где реального ассета ещё нет — использовать `ColorRect` или `Polygon2D` + тёмный овал тени у ног для визуального понимания глубины.
- **Коммуникация**: Глобальные события передавать через Autoload `EventBus`. Избегать жёстких путей `get_node("../../...")`.

## Physics Layers (2D)
- **Layer 1 (`Boundaries`)**: Верхняя и нижняя невидимые границы дороги (ограничивают выход игрока за пределы дороги по Y).
- **Layer 2 (`Player`)**: Хитбокс ног/тела игрока.
- **Layer 3 (`Enemies`)**: Хитбоксы ног/тела мобов.
- **Layer 4 (`Projectiles`)**: Стрелы игрока (маска пересечения только с Layer 3 `Enemies`).

## Directory Structure
- `res://autoloads/` — глобальные скрипты (`EventBus.gd`, `GameManager.gd`).
- `res://scenes/main/` — главная игровая сцена, фон и контейнер `Entities` (с `Y-sort`).
- `res://scenes/player/` — сцена и скрипты игрока.
- `res://scenes/enemies/` — сцены мобов и спавнер.
- `res://assets/` — исходные арт-ассеты (фон, спрайты врагов).