extends Node2D
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var pass_but: Area2D = $pass_but
@onready var audio: AudioStreamPlayer = $AudioStreamPlayer

signal move
func _ready() -> void:
	sprite_2d.set_region_rect(Rect2(16,208,48,32))
var clicked = false
func _on_pass_but_mouse_entered() -> void:
	if clicked == false:
		sprite_2d.set_region_rect(Rect2(16,304,48,32))

func _on_pass_but_mouse_exited() -> void:
	if clicked == false:
		sprite_2d.set_region_rect(Rect2(16,208,48,32))


func _on_not_but_mouse_entered() -> void:
	if clicked == false:
		sprite_2d.set_region_rect(Rect2(16,256,48,32))


func _on_not_but_mouse_exited() -> void:
	if clicked == false:
		sprite_2d.set_region_rect(Rect2(16,208,48,32))


func passer_move(result):
	Global.passer_state = false
	Global.passer_movement += result
func _on_pass_but_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.is_pressed() and Global.passer_state and clicked == false:
		clicked = true
		print(clicked)
		audio.set_stream(load("res://soundtrack/buttonclick.mp3"))
		audio.play()
		sprite_2d.set_region_rect(Rect2(16,304,48,32))
		if Global.passer["true"] == "true":
			Global.score += 1
			print("score:",Global.score)
			
		else:
			Global.strike += 1
			print("strike:",Global.strike)
		passer_move(2)
func _on_not_but_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.is_pressed() and Global.passer_state and clicked == false:
		clicked = true
		print(clicked)
		audio.set_stream(load("res://soundtrack/buttonclick.mp3"))
		audio.play()
		sprite_2d.set_region_rect(Rect2(16,256,48,32))
		
		if Global.passer["true"] == "false":
			Global.score += 1
			print("score:",Global.score)
			
		else:
			Global.strike += 1
			print("strike:",Global.strike)
		passer_move(1)
