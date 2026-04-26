extends AudioStreamPlayer


func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("click"):
		play()
