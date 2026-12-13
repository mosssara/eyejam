extends Node2D

@onready var label: Label = $Label
var frame = 0
var result = "score: "
var display_text = ""
func _ready() -> void:
	result += str(Global.score)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	frame += 1
	if result == display_text:
		set_process(false)
	if frame % 200 == 0:
		for i in result:
			display_text += result[display_text.length()]
			label.text = display_text

	
