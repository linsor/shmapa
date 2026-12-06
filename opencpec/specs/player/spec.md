# Specification

## Purpose
TBD

## Requirements

### Requirement: 8-Directional Movement in Left Zone
Игрок должен свободно перемещаться по осям X и Y в пределах отведённой зоны слева экрана.

#### Scenario: Moving within bounds
- **GIVEN** сцена `main.tscn` запущена и игрок находится в точке `(200, 500)`
- **WHEN** игрок зажимает клавиши направления (`WASD` или стрелки)
- **THEN** персонаж перемещается со скоростью `move_speed` и не может выйти за пределы `x: [120, 570]` и `y: [305, 975]`.

### Requirement: 2.5D Depth Sorting
Отрисовка сущностей на дороге должна зависеть от их координаты Y (чем ниже на экране, тем ближе к камере).

#### Scenario: Y-Sort container active
- **GIVEN** узел `Entities` в `main.tscn`
- **WHEN** проверяются его свойства
- **THEN** свойство `y_sort_enabled` установлено в `true`, а `CollisionShape2D` игрока расположен у его основания (`y ≈ 0`).
