extends AudioStreamPlayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var vol_tween = get_tree().create_tween()
	vol_tween.tween_property(self, "volume_db", Master.game_data["settings"]["music_volume"], 1)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_finished() -> void:
	play()


func _on_back_to_main_menu_pressed() -> void:
	var vol_tween = get_tree().create_tween()
	vol_tween.tween_property(self, "volume_db", -80, 1)


func _on_play_again_pressed() -> void:
	volume_db = -80
	var vol_tween = get_tree().create_tween()
	vol_tween.tween_property(self, "volume_db", Master.game_data["settings"]["music_volume"], 1)
	
	stream = load("res://Scenes/Battle/Audio/Music/xi - Oath of Steel.mp3")
	play()
