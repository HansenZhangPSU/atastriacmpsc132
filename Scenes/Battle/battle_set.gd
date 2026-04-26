extends Button

var studyset_name: String = ""
var idx: int = 0

signal chose_studyset(studyset_idx)

func _ready() -> void:
	name = studyset_name
	text = studyset_name


func _on_pressed() -> void:
	emit_signal("chose_studyset", idx)
