extends Node2D

const _LANE_MARK_COLOR: Color = Color(0.92, 0.88, 0.7, 0.95)
const _LANE_MARK_WIDTH: float = 80.0
const _LANE_MARK_HEIGHT: float = 8.0
const _LANE_MARK_PERIOD: float = 160.0

@onready var _background: Parallax2D = $Background


func _ready() -> void:
	_background.autoscroll = Vector2(-GameManager.world_speed, 0.0)
