extends AudioStreamPlayer


func _ready() -> void:
	var vol_tween = get_tree().create_tween()
	vol_tween.tween_property(self, "volume_db", Master.game_data["settings"]["music_volume"], 1)

func _on_finished() -> void:
	play()


func _on_back_to_main_menu_pressed() -> void:
	var vol_tween = get_tree().create_tween()
	vol_tween.tween_property(self, "volume_db", -80, 1)
