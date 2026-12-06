# Proposal: Setup World Scrolling & 2.5D Player Movement

## Intent
Создать базовую сцену с бесконечной прокруткой дороги и персонажа в левой зоне, способного двигаться во всех направлениях (вверх/вниз и немного вперёд/назад) с правильной Y-сортировкой.

## Scope
- Настройка `project.godot`: разрешение `1920x1080`, 4 слоя физики, действия ввода (`move_up`, `move_down`, `move_left`, `move_right`, `shoot`).
- Autoload `GameManager.gd` (`world_speed = 300.0`) и `EventBus.gd`.
- Главная сцена `res://scenes/main/main.tscn` с прокручиваемым фоном дороги, границами игровой зоны и контейнером `Entities` (`y_sort_enabled = true`).
- Сцена игрока `res://scenes/player/player.tscn` (`CharacterBody2D`) с тенью у ног и хитбоксом в нижней части.
