# Specification

## Purpose
Мир вокруг дороги: прокручиваемый лесной фон, посадка корней деревьев над игровой зоной и бесшовное повторение по горизонтали.

## Requirements

### Requirement: Root-Aligned Forest Background
Фон должен использовать `res://assets/backgraunds/forest.png` так, чтобы линия корней деревьев была чуть выше `y = 305`, а низ картинки совпадал с низом кадра `y = 1080`.

#### Scenario: Roots just above the playable top
- **GIVEN** запущена `main.tscn`
- **WHEN** `Background` инициализирован
- **THEN** `Forest` (`Sprite2D`) имеет равномерный масштаб `≈ 3.55`, позицию `y ≈ 487.9`, корни текстуры (`y = 114`) оказываются на экранных `y = 300`, а низ текстуры — на `y = 1080`

#### Scenario: Road falls where it may
- **GIVEN** тот же масштаб и позиция
- **WHEN** проверяется положение песчаной дороги
- **THEN** полоса дороги текстуры (`y = 142..251`) лежит на экранных `y ≈ 399..786`; жёсткая привязка к `305..975` не требуется

#### Scenario: Placeholder background removed
- **GIVEN** сцена `res://scenes/main/main.tscn`
- **WHEN** проверяется дерево `Background`
- **THEN** узлов `Sky`, `Road`, `FarCurb`, `NearCurb` нет, остаётся только `Forest`

### Requirement: Seamless Horizontal Tiling
Фон должен повторяться по горизонтали без видимого шва и прокручиваться вместе с миром.

#### Scenario: Infinite scrolling without seams
- **GIVEN** `Background` (`Parallax2D`) с `repeat_size`, равным ширине текстуры в мировых единицах (`≈ 1191`)
- **WHEN** `autoscroll = Vector2(-GameManager.world_speed, 0)` двигает фон влево
- **THEN** соседние копии стыкуются без разрыва (края текстуры совпадают), кадр не оголяется

### Requirement: Nearest-Neighbour Filtering
Спрайт фона должен сохранять пиксельную стилистику.

#### Scenario: Crisp upscaling
- **GIVEN** `Forest` (`Sprite2D`) с текстурой `336×334`, увеличенной в ~3.5 раза
- **WHEN** проверяется свойство `texture_filter`
- **THEN** оно равно `TEXTURE_FILTER_NEAREST` (`1`)
