extends Node2D

var editing_idx: int = 0

func _ready() -> void:
	refresh_sets_list()
	
	$ViewSets.show()
	$EditSets.hide()

func refresh_sets_list() -> void:
	
	for n in $ViewSets/ScrollContainer/SetHolder.get_children():
		n.queue_free()
	
	var studyset_idx: int = 0
	
	for studyset in Master.game_data["studysets"]:
		
		var study_button = load("res://Scenes/SetMaker/SetButton.tscn").instantiate()
		study_button.studyset_name = studyset["name"]
		study_button.idx = studyset_idx
		study_button.load_studyset.connect(load_studyset)
		study_button.delete_studyset.connect(delete_studyset)
		$ViewSets/ScrollContainer/SetHolder.add_child(study_button)
		
		studyset_idx += 1

func load_studyset(studyset_idx) -> void:
	
	$ViewSets.hide()
	$EditSets.show()
	
	editing_idx = studyset_idx
	
	refresh_flashcards()

func delete_studyset(studyset_idx):
	
	Master.game_data["studysets"].remove_at(studyset_idx)
	refresh_sets_list()
	
	Master.save_data()

func _on_create_set_pressed() -> void:
	
	var studyset_name: String = $ViewSets/NameSet.text
	
	if studyset_name == "":
		$PopupMessage.pop_up("Please enter a name for your set!")
		return
	
	Master.game_data["studysets"].append(
		{
			"name": studyset_name,
			"cards": []
		}
	)
	
	editing_idx = len(Master.game_data["studysets"]) - 1
	
	$ViewSets.hide()
	$EditSets.show()
	
	for n in $EditSets/ScrollContainer/CardHolder.get_children():
		n.queue_free()
	
	$ViewSets/NameSet.text = ""
	
	Master.save_data()


func _on_create_flashcard_pressed() -> void:
	
	Master.game_data["studysets"][editing_idx]["cards"].append(
		{
			"question": "", 
			"answer": ""
		})
	
	var flashcard_scene = load('res://Scenes/SetMaker/Flashcard.tscn').instantiate()
	flashcard_scene.update_flashcard.connect(update_flashcard)
	flashcard_scene.delete_flashcard.connect(delete_flashcard)
	flashcard_scene.idx = len(Master.game_data["studysets"][editing_idx]["cards"]) - 1
	$EditSets/ScrollContainer/CardHolder.add_child(flashcard_scene)
	
	Master.save_data()
	
func update_flashcard(new_question, new_answer, card_idx) -> void:
	
	Master.game_data["studysets"][editing_idx]["cards"][card_idx] = {
		"question": new_question,
		"answer": new_answer,
	}
	
	Master.save_data()

func delete_flashcard(card_idx):
	
	Master.game_data["studysets"][editing_idx]["cards"].remove_at(card_idx)
	
	for n in $EditSets/ScrollContainer/CardHolder.get_children():
		n.queue_free()
	
	refresh_flashcards()
	
func refresh_flashcards():
	var flashcard_idx: int = 0
	
	for flashcard in Master.game_data["studysets"][editing_idx]["cards"]:
		
		var flashcard_scene = load('res://Scenes/SetMaker/Flashcard.tscn').instantiate()
		flashcard_scene.update_flashcard.connect(update_flashcard)
		flashcard_scene.delete_flashcard.connect(delete_flashcard)
		flashcard_scene.idx = flashcard_idx
		
		flashcard_scene.get_node("QuestionSet").text = flashcard["question"]
		flashcard_scene.get_node("AnswerSet").text = flashcard["answer"]
		$EditSets/ScrollContainer/CardHolder.add_child(flashcard_scene)
		
		flashcard_idx += 1

func _on_back_to_view_pressed() -> void:
	$EditSets.hide()
	$ViewSets.show()
	
	for n in $EditSets/ScrollContainer/CardHolder.get_children():
		n.queue_free()
	
	refresh_sets_list()

var transition_destination: String = ""

func _on_back_to_main_menu_pressed() -> void:
	transition_destination = "res://Scenes/MainMenu/MainMenu.tscn"
	$Transition.transition_in()


func _on_cd_timeout() -> void:
	get_tree().change_scene_to_file(transition_destination)
