extends Panel

var idx = 0

signal update_flashcard(new_question, new_answer, card_idx)
signal delete_flashcard(card_idx)

func _ready() -> void:
	$SaveChanges.hide()


func _on_save_changes_pressed() -> void:
	emit_signal("update_flashcard", $QuestionSet.text, $AnswerSet.text, idx)
	$SaveChanges.hide()

func _on_question_set_text_changed(new_text: String) -> void:
	$SaveChanges.show()


func _on_answer_set_text_changed(new_text: String) -> void:
	$SaveChanges.show()


func _on_delete_flashcard_pressed() -> void:
	emit_signal("delete_flashcard", idx)
	queue_free()
