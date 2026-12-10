extends CanvasLayer
@onready var dialog_box: Control = $"dialog box"
@onready var dialog_text: Label = $"dialog box/dialog text"
@export_file("*.json") var dialog_module : String = "res://script/gamedialog.json"
var dialogs: Dictionary = {}
var cur_dialog: String = ""


func _ready() -> void:
	var file := FileAccess.open(dialog_module, FileAccess.READ)
	dialogs = JSON.parse_string(file.get_as_text())
	dialog_box.hide()
	start_dialog("start")
	cur_dialog = "start"
	#print(dialogs)
	
func start_dialog(key: String) -> void:
	dialog_box.show()
	dialog_text.set_text(dialogs[key]["text"])
	
func show_dialog_line(key) -> void:
	if key == null or key not in dialogs:
		dialog_box.hide()
	
func _unhandled_input(event : InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.is_pressed():
		cur_dialog = dialogs[cur_dialog]["next"]
		start_dialog(cur_dialog)
		print(dialogs[cur_dialog]["text"])
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
