extends Node2D
@onready var sprite_2d: Sprite2D = $Sprite2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	sprite_2d.set_region_rect(Rect2(96,208,48,16))
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	match Global.strike:
		1:
			sprite_2d.set_region_rect(Rect2(96,240,48,16))
		2:
			sprite_2d.set_region_rect(Rect2(96,272,48,16))
		3:
			sprite_2d.set_region_rect(Rect2(96,304,48,16))
			
