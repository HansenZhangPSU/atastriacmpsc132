extends Control


var enemy_health: float = 100.0
var my_health: float = 100.0

var correct_answer: String = ""

var studyset_idx = 0

var turn_order: Array = ["other", "me"]

func advance_turn():
	
	$Question.hide()
	$Answers.hide()
	$TypeAnswer.hide()
	
	if turn_order[0] == "other":
		my_health -= randf_range(5.0, 15.0)
		
		tween_health("me")
		
		if my_health <= 0:
			game_lose()
		else:
			$AdvanceTurn.start()
	
	else:
		
		$RnRPrompt.show()
	
	turn_order.append(turn_order.pop_at(0))

func draw_flashcard():
	
	var card_data: Dictionary = Master.game_data["studysets"][studyset_idx]["cards"][randi_range(0, len(Master.game_data["studysets"][studyset_idx]["cards"]) - 1 )]
	
	$Question/QuestionLabel.text = card_data["question"]
	
	var correct_idx = randi_range(0, 3)
	
	correct_answer = card_data["answer"]
	
	var wrong_answers: Array = []
	
	for flashcard in Master.game_data["studysets"][studyset_idx]["cards"]:
		
		if not flashcard["answer"] == correct_answer:
			wrong_answers.append(flashcard["answer"])
	
	match correct_idx:
		
		0:
			$Answers/Answer1.text = correct_answer
			$Answers/Answer2.text = wrong_answers.pop_at(randi_range(0, len(wrong_answers) - 1))
			$Answers/Answer3.text = wrong_answers.pop_at(randi_range(0, len(wrong_answers) - 1))
			$Answers/Answer4.text = wrong_answers.pop_at(randi_range(0, len(wrong_answers) - 1))
		
		1:
			$Answers/Answer1.text = wrong_answers.pop_at(randi_range(0, len(wrong_answers) - 1))
			$Answers/Answer2.text = correct_answer
			$Answers/Answer3.text = wrong_answers.pop_at(randi_range(0, len(wrong_answers) - 1))
			$Answers/Answer4.text = wrong_answers.pop_at(randi_range(0, len(wrong_answers) - 1))
		2:
			$Answers/Answer1.text = wrong_answers.pop_at(randi_range(0, len(wrong_answers) - 1))
			$Answers/Answer2.text = wrong_answers.pop_at(randi_range(0, len(wrong_answers) - 1))
			$Answers/Answer3.text = correct_answer
			$Answers/Answer4.text = wrong_answers.pop_at(randi_range(0, len(wrong_answers) - 1))
		3:
			$Answers/Answer1.text = wrong_answers.pop_at(randi_range(0, len(wrong_answers) - 1))
			$Answers/Answer2.text = wrong_answers.pop_at(randi_range(0, len(wrong_answers) - 1))
			$Answers/Answer3.text = wrong_answers.pop_at(randi_range(0, len(wrong_answers) - 1))
			$Answers/Answer4.text = correct_answer


func _on_advance_turn_timeout() -> void:
	advance_turn()


func _on_recognition_pressed() -> void:
	$RnRPrompt.hide()
	
	$Question.show()
	$Answers.show()
	
	draw_flashcard()


func _on_recall_pressed() -> void:
	$RnRPrompt.hide()
	
	$Question.show()
	$TypeAnswer.show()
	
	
	
	draw_flashcard()

func damage_calc(data):
	
	var type_multiplier: float = 1.0
	
	if data["type"] == "recall":
		type_multiplier = 1.5
	
	enemy_health -= data["power"] * type_multiplier
	tween_health("other")
	
	
	if enemy_health <= 0:
		game_win()

func tween_health(side):
	if side == "other":
		var other_health_tween: Tween = get_tree().create_tween().set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_OUT)
		other_health_tween.tween_property($OtherHP, "value", enemy_health, 1)
		
		$OtherHP.modulate = Color.RED
		var other_flash_tween: Tween = get_tree().create_tween().set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_OUT)
		other_flash_tween.tween_property($OtherHP, "modulate", Color.WHITE, 2)
	else:
		var my_health_tween: Tween = get_tree().create_tween().set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_OUT)
		my_health_tween.tween_property($MyHP, "value", my_health, 1)
		
		$MyHP.modulate = Color.RED
		var my_flash_tween: Tween = get_tree().create_tween().set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_OUT)
		my_flash_tween.tween_property($MyHP, "modulate", Color.WHITE, 2)
	
	
	

func _on_answer_1_pressed() -> void:
	
	if $Answers/Answer1.text == correct_answer:
		damage_calc({
			"type": "recognition",
			"power": randi_range(10, 15)
		})
	else:
		pass
		
	$AdvanceTurn.start()
	
	$Question.hide()
	$Answers.hide()
	$TypeAnswer.hide()


func _on_answer_2_pressed() -> void:
	if $Answers/Answer2.text == correct_answer:
		damage_calc({
			"type": "recognition",
			"power": randi_range(10, 15)
		})
	else:
		pass
	
	$AdvanceTurn.start()
	
	$Question.hide()
	$Answers.hide()
	$TypeAnswer.hide()


func _on_answer_3_pressed() -> void:
	if $Answers/Answer3.text == correct_answer:
		damage_calc({
			"type": "recognition",
			"power": randi_range(10, 15)
		})
	else:
		pass
	
	$AdvanceTurn.start()
	
	$Question.hide()
	$Answers.hide()
	$TypeAnswer.hide()


func _on_answer_4_pressed() -> void:
	if $Answers/Answer4.text == correct_answer:
		damage_calc({
			"type": "recognition",
			"power": randi_range(10, 15)
		})
	else:
		pass
	
	$AdvanceTurn.start()
	
	$Question.hide()
	$Answers.hide()
	$TypeAnswer.hide()


func _on_type_answer_text_submitted(new_text: String) -> void:
	
	if $TypeAnswer.text == correct_answer:
		damage_calc({
			"type": "recall",
			"power": randi_range(10, 15)
		})
	else:
		pass
	
	$AdvanceTurn.start()
	
	$Question.hide()
	$Answers.hide()
	$TypeAnswer.hide()
	
	$TypeAnswer.text = ""

func game_win():
	$AdvanceTurn.stop()
	
	$"../BGM".stream = load("res://Scenes/Battle/Audio/Music/mamomo - Follow The Light.mp3")
	$"../BGM".play()
	
	hide()
	$"../ResultsScreen".show()
	
	$"../ResultsScreen/ResultsPanel/Header".text = "Game Won!"

func game_lose():
	$AdvanceTurn.stop()
	
	$"../BGM".stream = load("res://Scenes/Battle/Audio/Music/mamomo - Follow The Light.mp3")
	$"../BGM".play()
	
	hide()
	$"../ResultsScreen".show()
	
	$"../ResultsScreen/ResultsPanel/Header".text = "Game Lost :c"
	
