extends Node2D

var transition_destination: String = ""


func _on_create_sets_pressed() -> void:
	transition_destination = "res://Scenes/SetMaker/SetMaker.tscn"
	$CanvasLayer/Transition.transition_in()


func _on_cd_timeout() -> void:
	get_tree().change_scene_to_file(transition_destination)


func _on_battle_pressed() -> void:
	transition_destination = "res://Scenes/Battle/Battle.tscn"
	$CanvasLayer/Transition.transition_in()


func _on_close_game_pressed() -> void:
	get_tree().quit()
