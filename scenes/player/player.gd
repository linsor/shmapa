class_name Player
extends CharacterBody2D

@export var move_speed: float = 280.0
@export var fire_interval: float = 0.50
@export var bullet_scene: PackedScene = preload("res://scenes/bullets/arrow.tscn")

var _fire_cooldown: float = 1.0

@onready var bow_point: Marker2D = $BowPoint


func _physics_process(_delta: float) -> void:
	var input_dir: Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = input_dir * move_speed
	move_and_slide()


func _process(delta: float) -> void:
	_fire_cooldown -= delta
	if _fire_cooldown > 0.0:
		return
	_fire_cooldown = fire_interval
	shoot()


func shoot() -> void:
	if bullet_scene == null:
		return
	var bullet: Area2D = bullet_scene.instantiate() as Area2D
	if bullet == null:
		return
	# Стрелы кладём в Entities (родитель игрока), чтобы они участвовали в Y-сортировке.
	var bullet_parent: Node2D = get_parent() as Node2D
	if bullet_parent == null:
		bullet_parent = get_tree().current_scene
	bullet_parent.add_child(bullet)
	bullet.global_transform = bow_point.global_transform
