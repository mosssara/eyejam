extends Node2D
@onready var timer: Timer = $Timer
@onready var timer_2: Timer = $Timer2
@onready var label: Label = $Label
@onready var audio: AudioStreamPlayer = $AudioStreamPlayer
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D


var goal = Vector2(578,200)
var movement_c = 0
func _ready() -> void:
	timer.start(3)
	label.hide()
	label.set_text(Global.passer["god"]+"\n"+Global.passer["rank"])
var state = true
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	animated_sprite_2d.set_global_rotation(0.0)
	if state == true:
		look_at(goal)
		position += transform.x * 200 * delta
		audio.set_stream(load("res://soundtrack/freesound_community-wood-step-sample-1-47664.mp3"))
		audio.play()
	if Global.passer_movement == 2:
		look_at(Vector2(-500,200))
		position += transform.x * 400 * delta
		audio.set_stream(load("res://soundtrack/freesound_community-wood-step-sample-1-47664.mp3"))
		audio.play()
		if timer_2.is_stopped():
			timer_2.start(4)
	elif Global.passer_movement == 3:
		look_at(Vector2(3000,200))
		position += transform.x * 400 * delta
		audio.set_stream(load("res://soundtrack/freesound_community-wood-step-sample-1-47664.mp3"))
		audio.play()
		if timer_2.is_stopped():
			timer_2.start(4)
	
func _on_area_2d_mouse_entered() -> void: #mouse hover
	if Global.passer_state == true:
		label.show()


func _on_area_2d_mouse_exited() -> void:
	label.hide()
func _on_timer_timeout() -> void:
	state = false
	Global.passer_state = true
	Global.passer_movement += 1


func _on_timer_2_timeout() -> void:
	if Global.strike == 3:
		print("lost")
	get_tree().reload_current_scene()
	Global.passer_movement = 0
