class_name SlimeSpawner
extends Node

const SPAWN_X: float = 2020.0
const MIN_INTERVAL: float = 1.5
const MAX_INTERVAL: float = 3.0
const MIN_SPAWN_Y: float = 350.0
const MAX_SPAWN_Y: float = 930.0
const MAX_ACTIVE_SLIMES: int = 8

@export var slime_scene: PackedScene
@export var entities: Node2D

var _rng: RandomNumberGenerator = RandomNumberGenerator.new()

@onready var _timer: Timer = $Timer


func _ready() -> void:
	_rng.randomize()
	_timer.one_shot = true
	_timer.timeout.connect(_on_spawn_timeout)
	_schedule_next_spawn()


func _schedule_next_spawn() -> void:
	_timer.start(_rng.randf_range(MIN_INTERVAL, MAX_INTERVAL))


func _on_spawn_timeout() -> void:
	_try_spawn()
	_schedule_next_spawn()


func _try_spawn() -> void:
	if slime_scene == null or entities == null:
		push_error("SlimeSpawner is missing slime_scene or entities.")
		return
	if _count_active_slimes() >= MAX_ACTIVE_SLIMES:
		return
	var slime: Slime = slime_scene.instantiate() as Slime
	if slime == null:
		push_error("SlimeSpawner failed to instantiate a Slime.")
		return
	slime.position = Vector2(SPAWN_X, _rng.randf_range(MIN_SPAWN_Y, MAX_SPAWN_Y))
	entities.add_child(slime)


func _count_active_slimes() -> int:
	var count: int = 0
	for child: Node in entities.get_children():
		if child is Slime:
			count += 1
	return count
