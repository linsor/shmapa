extends Node2D

const _LANE_MARK_COLOR: Color = Color(0.92, 0.88, 0.7, 0.95)
const _LANE_MARK_ROWS: Array[float] = [400.0, 530.0, 660.0, 790.0, 920.0]
const _LANE_MARK_WIDTH: float = 80.0
const _LANE_MARK_HEIGHT: float = 8.0
const _LANE_MARK_PERIOD: float = 160.0

@onready var _background: Parallax2D = $Background


func _ready() -> void:
	_background.autoscroll = Vector2(-GameManager.world_speed, 0.0)
	_build_lane_marks()


func _build_lane_marks() -> void:
	var marks: Node2D = Node2D.new()
	marks.name = "LaneMarks"
	_background.add_child(marks)
	var mark_count: int = int(1920.0 / _LANE_MARK_PERIOD)
	var index: int = 0
	for row_y: float in _LANE_MARK_ROWS:
		for i: int in mark_count:
			var mark: ColorRect = ColorRect.new()
			mark.name = "Mark%d" % index
			mark.mouse_filter = Control.MOUSE_FILTER_IGNORE
			mark.color = _LANE_MARK_COLOR
			mark.position = Vector2(float(i) * _LANE_MARK_PERIOD, row_y)
			mark.size = Vector2(_LANE_MARK_WIDTH, _LANE_MARK_HEIGHT)
			marks.add_child(mark)
			index += 1
