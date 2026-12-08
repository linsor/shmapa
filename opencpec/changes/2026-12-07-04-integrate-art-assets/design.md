# Technical Design: Art Assets Integration

## Aссеты
- `res://assets/backgraunds/forest.png` — `336×334`, единая картинка (деревья, трава, песчаная дорога). Края по X совпадают (проверено: средняя разница колонок `0` и `335` ≈ `0.7` из `765`) — тайлится без шва.
  - Корни деревьев заканчиваются на `y = 114` (ниже — трава).
  - Песчаная дорога в текстуре: `y ≈ 142..251`.
- `res://assets/enemy/slime/slime.png` — `64×80`, один кадр, пиксель-арт, видимая область `x: 6..52`, `y: 13..76`.

## Background: `res://scenes/main/main.tscn`
Удалить узлы `Sky`, `Road`, `FarCurb`, `NearCurb` внутри `Background`. Добавить:
- `Background` (`Parallax2D`) — `repeat_size` задаётся в коде (см. ниже), `autoscroll = Vector2(-GameManager.world_speed, 0)`.
  - `Forest` (`Sprite2D`): `texture = forest.png`, `centered = true`, `texture_filter = 1` (`TEXTURE_FILTER_NEAREST`), позиция и масштаб — из кода.

### Подгонка фона (`main.gd`)
Правило: **корни деревьев сидят чуть выше `y = 305`**, а картинка растягивается так, чтобы её низ совпал с низом кадра (`y = 1080`). Положение дороги жёстко не фиксируется — «как ляжет».

Константы:
```gdscript
const _BG_ROOT_LINE_PX: float = 114.0   # последняя строка с корнями в forest.png
const _ROAD_TOP_Y: float = 305.0        # верх игровой дороги; корни должны быть чуть выше
const _ROOT_GAP_PX: float = 5.0         # насколько корни выше 305
const _SCREEN_HEIGHT: float = 1080.0
```

`_ready()`:
- `_background.autoscroll = Vector2(-GameManager.world_speed, 0.0)`
- `_fit_background()`

`_fit_background()`:
```gdscript
var texture_size: Vector2 = _forest.texture.get_size()
var root_screen_y: float = _ROAD_TOP_Y - _ROOT_GAP_PX  # 300
var scale_factor: float = (_SCREEN_HEIGHT - root_screen_y) / (texture_size.y - _BG_ROOT_LINE_PX)
# (1080 - 300) / (334 - 114) = 780 / 220 ≈ 3.5455
_forest.scale = Vector2(scale_factor, scale_factor)
# низ текстуры на 1080, по X спрайт центрирован в 0 и тайлится
_forest.position = Vector2(0.0, _SCREEN_HEIGHT - texture_size.y * 0.5 * scale_factor)  # y ≈ 487.9
_background.repeat_size = Vector2(texture_size.x * scale_factor, 0.0)                   # ≈ 1191.3
```

Расчётные значения при текущем ассете:
- `scale ≈ 3.5455`;
- `position ≈ (0, 487.9)`, верх текстуры уходит за кадр на `≈ -104 px` (обрезается верх ~29 px крон, ~25% высоты деревьев);
- корни (`y = 114`) → экранные `y = 300`, то есть `305` на `5 px` ниже корней;
- песчаная дорога (`y = 142..251`) → экранные `y ≈ 399..786`;
- низ текстуры (`y = 334`) → `y = 1080`, кадр заполнен полностью;
- `repeat_size ≈ (1191.3, 0)`: картинка шириной ≈1191 px повторяется по X без шва.

Удалить из `main.gd`: константы `_LANE_MARK_*`, метод `_build_lane_marks()` и его вызов.

## Slime: `res://scenes/enemies/slime.tscn`
- `Shadow` — овал под ноги, увеличить до ~`110×18` в `(0, 0)`, тёмный полупрозрачный.
- `Visual` — **`Sprite2D`** вместо `ColorRect`:
  - `texture = slime.png`, `centered = true` (по умолчанию), `texture_filter = 1` (`TEXTURE_FILTER_NEAREST`), `flip_h = false`.
  - `scale = Vector2(2.0, 2.0)` (визуально ~`128×160`, видимая часть ~`94×128`).
  - `position = Vector2(0, -72)`: источник `y = 76` (низ видимой области) при центре текстуры `y = 40` даёт смещение `(76 - 40) * 2 = 72` — низ спрайта встаёт ровно на точку ног `y = 0`.
- `CollisionShape2D` — `RectangleShape2D` `90×20` в `(0, -7)` (шире под новый спрайт, по-прежнему только у ног).

Логика `slime.gd` не меняется.

## Порядок блоков и типизация
Соблюдать `opencpec/project.md`: `class_name`/`extends` → `signal` → `enum`/`const` → `@export` → переменные → `@onready` → встроенные методы → публичные/приватные методы. Все переменные и возвращаемые значения типизированы.

## Acceptance / Verification
- `godot --headless --quit` — без ошибок парсинга.
- При запуске `main.tscn`:
  - корни деревьев видны на `y ≈ 300`, `305` — на траве сразу под ними;
  - низ картинки совпадает с низом кадра (пустых полос нет);
  - фон прокручивается влево и тайлится без видимого шва;
  - слизни появляются справа и выглядят как спрайт `slime.png` в 2×, низ спрайта совпадает с землёй;
  - Y-сортировка и удаление за левым краем работают как раньше.
