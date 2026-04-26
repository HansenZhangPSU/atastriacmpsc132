extends TextureButton

func _ready() -> void:
	modulate.a = 0.5

func _on_mouse_entered() -> void:
	modulate.a = 1




func _on_mouse_exited() -> void:
	modulate.a = 0.5
