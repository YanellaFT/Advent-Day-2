extends Node

@onready var player = $Node2D/Player
@onready var borders = $borders

func _process(delta: float) -> void:
	borders.position.x = player.position.x
	
