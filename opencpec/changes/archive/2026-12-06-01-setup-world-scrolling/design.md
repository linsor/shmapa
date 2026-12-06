# Technical Design: World & Player Base

## Scene Tree: `res://scenes/main/main.tscn`
- `Main` (`Node2D`)
  - `Background` (`Parallax2D`, `repeat_size = Vector2(1920, 0)`, `autoscroll = Vector2(-300, 0)`) — визуал неба и полосы дороги (`ColorRect` / разметка).
  - `PlayableBounds` (`StaticBody2D`, Collision Layer 1) — 4 `CollisionShape2D` (`WorldBoundaryShape2D` или прямоугольники), ограничивающие зону `x: [120, 570]`, `y: [570, 975]`.
  - `Entities` (`Node2D`, `y_sort_enabled = true`)
    - `Player` (инстанс `res://scenes/player/player.tscn`, стартовая позиция `Vector2(300, 750)`).

## Scene Tree: `res://scenes/player/player.tscn`
- `Player` (`CharacterBody2D`, Collision Layer 2, Collision Mask 1)
  - `Shadow` (`Polygon2D` или `ColorRect`, тёмный полупрозрачный овал в `(0, 0)`) — точка отсчёта глубины (ноги).
  - `Visual` (`ColorRect`, размер `60x120`, смещён вверх `position = Vector2(-20, -80)`) — тело персонажа.
  - `BowPoint` (`Marker2D`, `position = Vector2(25, -45)`) — точка вылета стрел на будущее.
  - `CollisionShape2D` (`RectangleShape2D`, размер `54x20`, `position = Vector2(0, -7)`) — узкий хитбокс строго у ног для 2.5D-перспективы.

## Movement Logic (`player.gd`)
- `@export var move_speed: float = 280.0`
- В `_physics_process(delta)`: считывать вектор `Input.get_vector("move_left", "move_right", "move_up", "move_down")`, задавать `velocity = input_dir * move_speed` и вызывать `move_and_slide()`.