extends Node2D
@onready var collision_shape_2d: CollisionShape2D = $Area2D/CollisionShape2D
@onready var sprite_2d: Sprite2D = $Area2D/Sprite2D
@onready var blooddrawer: Node2D = $"."
var knife_used = false
@onready var timer: Timer = $Timer
@onready var audio: AudioStreamPlayer = $AudioStreamPlayer
@onready var timer_2: Timer = $Timer2
@onready var timer_3: Timer = $Timer3

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	sprite_2d.set_region_rect(Rect2(97,18,14,29))


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_area_2d_mouse_entered() -> void: #mouse hover
	if knife_used == false:
		sprite_2d.set_position(Vector2(0,-10))
		sprite_2d.set_region_rect(Rect2(80,17,16,31))


func _on_area_2d_mouse_exited() -> void:
	if knife_used == false:
		sprite_2d.set_position(Vector2(0,0))
		sprite_2d.set_region_rect(Rect2(96,16,16,31))


func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.is_pressed() and Global.passer_state and knife_used == false:
		knife_used = true
		print(knife_used)
		audio.set_stream(load("res://soundtrack/knifescrape.mp3"))
		audio.play()
		sprite_2d.set_global_position(Vector2(200,490))
		sprite_2d.set_region_rect(Rect2(8,125,80,67))
		timer.start(3)


func _on_timer_timeout() -> void:
	blooddrawer.hide()
	audio.set_stream(load("res://soundtrack/pickup.mp3"))
	audio.play()
	timer_2.start(3)
	
func _on_timer_2_timeout() -> void:
	audio.set_stream(load("res://soundtrack/freesound_community-knife-stab-pull-7005.mp3"))
	audio.play()
	timer_3.start(4)
	
func _on_timer_3_timeout() -> void:
	audio.set_stream(load("res://soundtrack/itemplace.mp3"))
	audio.play()
	blooddrawer.show()
	blooddrawer.set_position(Vector2(blooddrawer.get_position()[0]-20,blooddrawer.get_position()[1]))
	match Global.passer["blood_color"]:
			"grey":
				sprite_2d.set_region_rect(Rect2(81,49,32,20))
			"green":
				sprite_2d.set_region_rect(Rect2(81,81,29,21))
			"???":
				sprite_2d.set_region_rect(Rect2(113,49,29,21))
