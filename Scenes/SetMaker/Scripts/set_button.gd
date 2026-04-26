extends Button

var studyset_name: String = ""
var idx: int = 0

signal load_studyset(studyset_idx)
signal delete_studyset(studyset_idx)

func _ready() -> void:
	name = studyset_name
	text = studyset_name


func _on_pressed() -> void:
	emit_signal("load_studyset", idx)


func _on_delete_set_pressed() -> void:
	emit_signal("delete_studyset", idx)
