extends Node

var packed = load("res://scene/passer.tscn")
var passer_object = packed.instantiate()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.random_passer()
	get_tree().current_scene.add_child(passer_object)
	passer_object.set_position(Vector2(-100,200))
	print(Global.passer)
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
