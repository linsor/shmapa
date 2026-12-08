class_name Slime
extends CharacterBody2D

const DESPAWN_X: float = -200.0
@export var max_health = 30.0
var current_health: float

func _ready() -> void:
		current_health = max_health

func take_damage(amount: float) -> void:
	current_health -= amount
	modulate = Color.RED
	await get_tree().create_timer(0.1).timeout
	modulate = Color.WHITE
	
	if current_health <= 0:
		die()
		
func die() -> void:
	queue_free()

func _physics_process(_delta: float) -> void:
	velocity = Vector2(-(GameManager.world_speed), 0.0)
	move_and_slide()
	if global_position.x < DESPAWN_X:
		queue_free()
	
