extends Node2D
@onready var animated_sprite_2d: AnimatedSprite2D = $Area2D/AnimatedSprite2D
@onready var sprite_2d: Sprite2D = $Area2D/Sprite2D
@onready var audio: AudioStreamPlayer = $AudioStreamPlayer
@onready var timer: Timer = $Timer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	animated_sprite_2d.hide()
	sprite_2d.set_region_rect(Rect2(160,0,32,32))
var circle_active = false
func _on_area_2d_mouse_entered() -> void: #mouse hover
	if circle_active == false:
		sprite_2d.set_region_rect(Rect2(208,0,32,32))


func _on_area_2d_mouse_exited() -> void:
	if circle_active == false:
		sprite_2d.set_region_rect(Rect2(160,0,32,32))
		
func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.is_pressed() and Global.passer_state and circle_active == false:
		circle_active = true
		print(circle_active)
		audio.set_stream(load("res://soundtrack/magicstart.mp3"))
		audio.play()
		animated_sprite_2d.show()
		sprite_2d.hide()
		animated_sprite_2d.play("circle_tweak")
		timer.start(4)
func _on_timer_timeout() -> void:
	animated_sprite_2d.stop()
	animated_sprite_2d.hide()
	sprite_2d.show()
	audio.set_stream(load("res://soundtrack/magic finish.mp3"))
	audio.play()
	match Global.passer["blood_type"]:
		"s":
			sprite_2d.set_region_rect(Rect2(256,48,32,32))
		"o":
			sprite_2d.set_region_rect(Rect2(160,96,32,32))
		"d":
			sprite_2d.set_region_rect(Rect2(256,96,32,32))
		"a":
			sprite_2d.set_region_rect(Rect2(160,144,32,32))
		"b":
			sprite_2d.set_region_rect(Rect2(256,144,32,32))
		"g":
			sprite_2d.set_region_rect(Rect2(160,192,32,32))
		"???":
			sprite_2d.set_region_rect(Rect2(256,192,32,32))
