# Specification

## Purpose
Поведение врагов-слизней на дороге: движение навстречу игроку справа налево, жизнь внутри Y-сортированного контейнера и удаление за пределами экрана.

## Requirements

### Requirement: Right-to-Left Walking
Слизень должен двигаться по дороге справа налево со скоростью, равной скорости прокрутки мира плюс собственная скорость шага.

#### Scenario: Walking without changing lane
- **GIVEN** запущена `main.tscn`, слизень `Slime01` находится в `Entities` с `position = (1500, 700)`
- **WHEN** проходят кадры физики
- **THEN** слизень движется влево со скоростью `GameManager.world_speed + base_speed` (по умолчанию `300 + 60 = 360 px/s`), а его `position.y` остаётся `700`

#### Scenario: Passes through the player
- **GIVEN** игрок и слизень находятся в одной точке по X и Y
- **WHEN** слизень проходит через позицию игрока
- **THEN** ни один из них не отталкивается и не останавливается (слизень не сталкивается с игроком)

### Requirement: 2.5D Presence in Entities
Слизень должен участвовать в Y-сортировке и иметь точку привязки на уровне земли.

#### Scenario: Y-sorted with feet at origin
- **GIVEN** сцена `res://scenes/enemies/slime.tscn`
- **WHEN** проверяется дерево сцены
- **THEN** корень — `CharacterBody2D` на слое `3` (`Enemies`) с маской `0`, `CollisionShape2D` расположен у основания (`y ≈ 0`), а инстанс в `main.tscn` находится внутри `Entities` с `y_sort_enabled = true`

### Requirement: Despawn Off-Screen
Слизень должен удаляться, когда уходит за левый край экрана.

#### Scenario: Freed past the left edge
- **GIVEN** слизень движется влево
- **WHEN** его `global_position.x` становится меньше `-200`
- **THEN** слизень вызывает `queue_free()` и перестаёт существовать в дереве сцены
