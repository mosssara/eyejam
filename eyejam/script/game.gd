extends Node
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer

var packed = load("res://scene/passer.tscn")
var passer_object = packed.instantiate()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.random_passer()
	get_tree().current_scene.add_child(passer_object)
	passer_object.set_position(Vector2(-100,200))
	print(Global.passer)
	audio_stream_player.play()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Global.strike == 3:
		get_tree().change_scene_to_file("res://scene/end.tscn")

func _on_audio_stream_player_finished() -> void:
	print("replay music")
	audio_stream_player.play()
