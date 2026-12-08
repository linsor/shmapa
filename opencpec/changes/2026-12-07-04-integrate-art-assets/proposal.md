# Proposal: Integrate Art Assets (Forest Background & Slime Sprite)

## Intent
Заменить процедурные плейсхолдеры на реальные ассеты: лесной фон `forest.png` вместо `ColorRect`-неба/дороги/бордюров и спрайт слизня `slime.png` вместо цветного прямоугольника. Геймплей (движение, спавн, Y-сортировка, despawn) не меняется.

## Scope
- Новый узел `Forest` (`Sprite2D`) в `res://scenes/main/main.tscn` внутри `Background` (`Parallax2D`), замена `Sky`, `Road`, `FarCurb`, `NearCurb`.
- `res://scenes/main/main.gd`: удаление процедурной разметки (`_build_lane_marks()`), добавление подгонки фона: корни деревьев чуть выше `y = 305`, низ картинки на `y = 1080`, дорога ложится «как ляжет».
- `res://scenes/enemies/slime.tscn`: `Visual` становится `Sprite2D` с `slime.png` (масштаб `2×`), корректировка `Shadow` и хитбокса.
- Живые спецификации: новая `opencpec/specs/world/spec.md`, обновление `opencpec/specs/enemies/spec.md`.
- `opencpec/project.md`: упоминание каталога `res://assets/`.

## Out of Scope
- Анимации (idle/squash-stretch), спрайт-листы, смена ориентации слизня (`flip_h` не используется).
- Переименование каталога `assets/backgraunds/` (опечатка сохраняется, пути берутся как есть).
- Изменения логики спавна и движения.
- Новые слои/шейдеры, параллакс в несколько слоёв.

## Dependencies
Шаги 02 (`2026-12-06-02-add-slime-enemy`) и 03 (`2026-12-06-03-add-slime-spawner`) должны быть реализованы до или вместе с этим изменением: здесь правятся их сцены.
