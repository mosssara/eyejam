extends CanvasLayer
@onready var dialog_box: Control = $"dialog box"
@onready var dialog_text: Label = $"dialog box/dialog text"
@onready var choice_1: Button = $"choice box/choice1"
@onready var choice_2: Button = $"choice box/choice2"
@onready var dialog_maneger: CanvasLayer = $"."

@export_file("*.json") var dialog_module : String = "res://script/gamedialog.json"
var dialogs: Dictionary = {}
var cur_dialog: String = ""


func _ready() -> void:
	var file := FileAccess.open(dialog_module, FileAccess.READ)
	dialogs = JSON.parse_string(file.get_as_text())
	dialog_box.hide()
	start_dialog("start")
	cur_dialog = "start"
	choice_1.hide()
	choice_2.hide()
	#print(dialogs)
	
func start_dialog(key: String) -> void:
	dialog_box.show()
	dialog_text.set_text(dialogs[key]["text"])
	
func show_dialog_line(key) -> void:
	if key == null or key not in dialogs:
		dialog_box.hide()
var choice_pause = false
func _unhandled_input(event : InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.is_pressed() and choice_pause == false:
		if "end" in dialogs[cur_dialog]["next"]:
			dialog_maneger.hide()
			get_tree().change_scene_to_file("res://scene/game.tscn")
			return
		cur_dialog = dialogs[cur_dialog]["next"]
		start_dialog(cur_dialog)
		
		if "choices" in dialogs[cur_dialog]:
			choice_1.show()
			choice_2.show()
			print("choice")
			choice_pause = true
			return
		
			

		
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_choice_1_button_down() -> void:
	choice_pause = false
	choice_1.hide()
	choice_2.hide()
	cur_dialog = "tutorial_1"
	start_dialog(cur_dialog)
	
func _on_choice_2_button_down() -> void:
	choice_pause = false
	choice_1.hide()
	choice_2.hide()
	cur_dialog = "2"
	start_dialog(cur_dialog)
