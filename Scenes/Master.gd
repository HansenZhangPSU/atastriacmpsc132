extends Node


var game_data: Dictionary = {
	"studysets": [],
	"settings": {
		"music_volume": 0.0,
	}
}

func _ready() -> void:
	
	if not FileAccess.file_exists("user://atastria_data.json"):
		save_data()
	
	load_data()
	

func load_data() -> void:
	var file = FileAccess.open("user://atastria_data.json", FileAccess.READ)
	var text = file.get_as_text()
	var test_json_conv = JSON.new()
	test_json_conv.parse(text)
	game_data = test_json_conv.get_data()
	

func save_data() -> void:
	var file = FileAccess.open("user://atastria_data.json", FileAccess.WRITE)
	file.store_line(JSON.stringify(game_data))
	file.close()
