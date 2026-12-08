# Tasks: Integrate Art Assets

> Выполнять после (или вместе с) реализацией шагов 02 и 03.

- [x] 1. В `main.tscn` удалить `Sky`, `Road`, `FarCurb`, `NearCurb`; добавить `Forest` (`Sprite2D`, `texture = res://assets/backgraunds/forest.png`, `texture_filter = 1`) внутрь `Background`.
- [x] 2. В `main.gd` удалить константы `_LANE_MARK_*` и метод `_build_lane_marks()`; добавить константы `_BG_ROOT_LINE_PX = 114.0`, `_ROAD_TOP_Y = 305.0`, `_ROOT_GAP_PX = 5.0`, `_SCREEN_HEIGHT = 1080.0`, `@onready var _forest: Sprite2D = $Background/Forest` и `_fit_background()` по `design.md`.
- [x] 3. В `_fit_background()` считать `scale ≈ 3.5455`, `position.y ≈ 487.9` (низ текстуры на `1080`, корни на `300`) и `repeat_size ≈ 1191.3`; вызывать после установки `autoscroll` в `_ready()`.
- [x] 4. В `slime.tscn` заменить `Visual` (`ColorRect`) на `Sprite2D` с `slime.png`: `scale = 2.0`, `position = (0, -72)`, `texture_filter = 1`, `flip_h = false`; увеличить `Shadow` до `110×18`, хитбокс — `90×20`.
- [x] 5. Обновить `opencpec/specs/enemies/spec.md` (спрайт, привязка низа к ногам) и `opencpec/specs/world/spec.md` (посадка по корням, низ на 1080, тайлинг).
- [x] 6. Добавить в `opencpec/project.md` строку про `res://assets/`.
- [x] 7. Проверить `godot --headless --quit`; запустить `main.tscn` и убедиться: корни над `305`, низ фона на `1080`, шва при прокрутке нет, слизни 2× с низом на земле, Y-сортировка и despawn не сломаны.
