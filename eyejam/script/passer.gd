extends Node2D
@onready var timer: Timer = $Timer
@onready var timer_2: Timer = $Timer2


var goal = Vector2(578,200)
var movement_c = 0
func _ready() -> void:
	timer.start(3)
var state = true
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if state == true:
		look_at(goal)
		position += transform.x * 200 * delta
	if Global.passer_movement == 2:
		look_at(Vector2(-500,200))
		position += transform.x * 400 * delta
		if timer_2.is_stopped():
			timer_2.start(4)
	elif Global.passer_movement == 3:
		look_at(Vector2(3000,200))
		position += transform.x * 400 * delta
		if timer_2.is_stopped():
			timer_2.start(4)
func _on_timer_timeout() -> void:
	state = false
	Global.passer_state = true
	Global.passer_movement += 1


func _on_timer_2_timeout() -> void:
	get_tree().reload_current_scene()
	Global.passer_movement = 0
