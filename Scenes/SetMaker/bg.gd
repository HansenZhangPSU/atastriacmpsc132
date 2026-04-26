extends TextureRect

# Speed of the parallax effect
var parallax_speed = Vector2(0.005, 0.005)

# Offset for the parallax effect
var parallax_offset = Vector2(0, 0)

func _ready() -> void:
	parallax_offset = Vector2(position.x, position.y)


func _process(_delta):
	# Get the mouse position
	var mouse_pos = get_viewport().get_mouse_position() * -1
	
	# Calculate the new position based on the mouse position, the parallax speed, and the offset
	var new_pos = mouse_pos * parallax_speed + parallax_offset
	
	# Set the position of the object
	self.position = new_pos
