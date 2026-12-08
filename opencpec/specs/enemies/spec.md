# Specification

## Purpose
Поведение врагов-слизней на дороге: движение навстречу игроку справа налево, жизнь внутри Y-сортированного контейнера, спавн за правым краем и удаление за пределами экрана.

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

### Requirement: Sprite Visual
Слизень должен отображаться спрайтом `res://assets/enemy/slime/slime.png`, а не цветным прямоугольником, с низом спрайта на уровне точки ног.

#### Scenario: Sprite feet aligned with origin
- **GIVEN** сцена `res://scenes/enemies/slime.tscn`
- **WHEN** проверяется узел `Visual`
- **THEN** это `Sprite2D` с текстурой `slime.png`, `scale = Vector2(2, 2)`, `texture_filter = TEXTURE_FILTER_NEAREST`, `flip_h = false` и `position.y = -72`, так что низ видимой области текстуры (`y = 76` при центре `40`) совпадает с `y = 0` узла

#### Scenario: No placeholder body left
- **GIVEN** сцена `res://scenes/enemies/slime.tscn`
- **WHEN** проверяется узел `Visual`
- **THEN** это не `ColorRect`, процедурного прямоугольника тела больше нет

### Requirement: Despawn Off-Screen
Слизень должен удаляться, когда уходит за левый край экрана.

#### Scenario: Freed past the left edge
- **GIVEN** слизень движется влево
- **WHEN** его `global_position.x` становится меньше `-200`
- **THEN** слизень вызывает `queue_free()` и перестаёт существовать в дереве сцены

### Requirement: Automatic Spawning
Слизни должны появляться автоматически за правым краем экрана через случайный интервал и в случайной полосе дороги.

#### Scenario: Spawning off-screen at a random road lane
- **GIVEN** запущена `main.tscn` и `SlimeSpawner` активен
- **WHEN** истекает случайный интервал в диапазоне `[1.5, 3.0]` секунд
- **THEN** в `Entities` добавляется новый слизень с `x = 2020` и `y` из диапазона `[350, 960]`

#### Scenario: Respecting the active limit
- **GIVEN** в `Entities` уже `8` живых слизней
- **WHEN** истекает очередной интервал спавна
- **THEN** новый слизень не создаётся, а планирование следующего спавна продолжается; после удаления слизня за левым краем лимит освобождается

#### Scenario: Missing spawner references do not crash
- **GIVEN** у `SlimeSpawner` не назначены `slime_scene` или `entities`
- **WHEN** истекает интервал спавна
- **THEN** в лог выводится `push_error`, игра продолжает работать без падения
