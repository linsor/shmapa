# Technical Design: Slime Spawner

## Script: `res://scenes/enemies/slime_spawner.gd`
- `class_name SlimeSpawner`, `extends Node`.
- Константы:
  - `SPAWN_X: float = 2020.0` — за правым краем кадра (viewport `1920`).
  - `MIN_INTERVAL: float = 1.5`, `MAX_INTERVAL: float = 3.0`.
  - `MIN_SPAWN_Y: float = 350.0`, `MAX_SPAWN_Y: float = 960.0` — внутри полотна дороги, с отступом от бордюров (`FarCurb` ≈ `259`, `NearCurb` ≈ `984`).
  - `MAX_ACTIVE_SLIMES: int = 8`.
- Экспорты:
  - `@export var slime_scene: PackedScene` — сцена `res://scenes/enemies/slime.tscn`.
  - `@export var entities: Node2D` — контейнер `Entities` из `main.tscn` (назначается в инспекторе, без `get_node` по жёсткому пути).
- Приватные:
  - `@onready var _timer: Timer = $Timer`
  - `_rng: RandomNumberGenerator = RandomNumberGenerator.new()`

### Логика
- `_ready()`:
  - `_rng.randomize()`
  - `_timer.one_shot = true`
  - `_timer.timeout.connect(_on_spawn_timeout)`
  - `_schedule_next_spawn()` — первый спавн через случайный интервал.
- `_schedule_next_spawn()`: `_timer.start(_rng.randf_range(MIN_INTERVAL, MAX_INTERVAL))`.
- `_on_spawn_timeout()`:
  - `_try_spawn()`
  - `_schedule_next_spawn()` (планирование продолжается всегда, даже если лимит достигнут)
- `_try_spawn()`:
  - если `slime_scene == null` или `entities == null` — `push_error(...)` и выход (без падения).
  - если `_count_active_slimes() >= MAX_ACTIVE_SLIMES` — выход.
  - `var slime: Slime = slime_scene.instantiate() as Slime`
  - `slime.position = Vector2(SPAWN_X, _rng.randf_range(MIN_SPAWN_Y, MAX_SPAWN_Y))`
  - `entities.add_child(slime)`
- `_count_active_slimes() -> int`: считать детей `entities`, у которых `child is Slime` (полагаться на класс, а не на имя узла).

## Scene Changes: `res://scenes/main/main.tscn`
- Добавить `ext_resource` на `res://scenes/enemies/slime_spawner.gd` и на `res://scenes/enemies/slime.tscn`.
- Под `Main` (на одном уровне с `Entities`, **не внутри** него) добавить:
  - `SlimeSpawner` (`Node`, `script = slime_spawner.gd`, `slime_scene = slime.tscn`, `entities = NodePath("../Entities")`)
    - `Timer` (`Timer`, `one_shot = true`) — запускается из кода.

Спавнер — `Node`, а не `Node2D`: он не имеет трансформа и не участвует в Y-сортировке `Entities`. Новые слизни добавляются прямыми детьми `Entities`, поэтому автоматически попадают в Y-sort и наследуют поведение из `specs/enemies`.

## Порядок блоков скрипта
Соблюдать `opencpec/project.md`: `class_name`/`extends` → `signal` → `enum`/`const` → `@export` → переменные → `@onready` → встроенные методы → публичные/приватные методы. Полная типизация аргументов и возвращаемых значений, приватные члены с префиксом `_`.

## Acceptance / Verification
- `godot --headless --quit` — без ошибок парсинга и без `push_error` в выводе.
- При запуске `main.tscn`:
  - первый слизень появляется через `1.5–3.0` с у `x = 2020`;
  - новые слизни идут потоком с случайным интервалом в том же диапазоне;
  - `Y` каждого нового слизня лежит в `[350, 960]` и различается между спавнами;
  - одновременно в `Entities` не больше `8` живых слизней;
  - слизни уходят влево и удаляются при `x < -200`, освобождая слот лимита;
  - порядок отрисовки с игроком по-прежнему определяется `Y`.
