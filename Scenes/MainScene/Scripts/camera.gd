extends Camera2D

@onready var player: CharacterBody2D = $"../PlayerOverworld"

@export var SPEED: float = 10.0

func _process(delta: float) -> void:
	position = lerp(position, player.position, SPEED * delta)
