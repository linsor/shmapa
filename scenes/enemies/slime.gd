class_name Slime
extends CharacterBody2D

const DESPAWN_X: float = -200.0

@export var base_speed: float = 60.0


func _physics_process(_delta: float) -> void:
	velocity = Vector2(-(GameManager.world_speed + base_speed), 0.0)
	move_and_slide()
	if global_position.x < DESPAWN_X:
		queue_free()
		print("Sprite dispawn")
	
