extends Camera2D

var pulse_tween: Tween
var zoom_tween: Tween

func pulse(strength, duration) -> void:
	if pulse_tween:
		pulse_tween.kill()
		
	zoom = Vector2(strength, strength)
		
	pulse_tween = get_tree().create_tween().set_trans(Tween.TRANS_ELASTIC).set_ease(Tween.EASE_OUT)
	pulse_tween.tween_property(self, "zoom", Vector2(1, 1), duration)

func _ready() -> void:
	zoom = Vector2(1.5, 1.5)
	zoom_tween = get_tree().create_tween().set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_OUT)
	zoom_tween.tween_property(self, "zoom", Vector2(1, 1), 1.5)


func _on_opening_timeout() -> void:
	
	
	pass
