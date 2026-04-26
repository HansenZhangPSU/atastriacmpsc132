extends Node2D

func _ready() -> void:
	refresh_sets_list()
	$PickSet.show()
	$BattleUI.hide()
	$ResultsScreen.hide()


func refresh_sets_list() -> void:
	
	for n in $PickSet/ScrollContainer/SetHolder.get_children():
		n.queue_free()
	
	var studyset_idx: int = 0
	
	for studyset in Master.game_data["studysets"]:
		
		var study_button = load("res://Scenes/Battle/BattleSet.tscn").instantiate()
		study_button.studyset_name = studyset["name"]
		study_button.idx = studyset_idx
		study_button.chose_studyset.connect(chose_studyset)
		$PickSet/ScrollContainer/SetHolder.add_child(study_button)
		
		studyset_idx += 1

func chose_studyset(studyset_idx):
	$PickSet.hide()
	$BattleUI.show()
	$BattleUI.studyset_idx = studyset_idx
	$BattleUI/AdvanceTurn.start()
	
	$BattleUI.my_health = 100.0
	$BattleUI.enemy_health = 100.0

var transition_destination: String = ""

func _on_back_to_main_menu_pressed() -> void:
	transition_destination = "res://Scenes/MainMenu/MainMenu.tscn"
	$Transition.transition_in()


func _on_cd_timeout() -> void:
	get_tree().change_scene_to_file(transition_destination)


func _on_play_again_pressed() -> void:
	$PickSet.show()
	$ResultsScreen.hide()
