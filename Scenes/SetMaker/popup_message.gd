extends Panel

func _ready() -> void:
	scale = Vector2(0, 0)
	hide()

func pop_up(message):
	
	$PopupText.text = message
	
	show()
	
	var tween: Tween = get_tree().create_tween().set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "scale", Vector2(1, 1), 0.5)


func _on_close_pressed() -> void:
	var tween: Tween = get_tree().create_tween().set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "scale", Vector2(0, 0), 0.5)
	
	tween.tween_callback(hide)
