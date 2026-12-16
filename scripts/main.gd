extends Node

const icicles_scene = preload("res://scenes/icicles.tscn")

const SPACING = 450.0
const SPAWN_AHEAD = 1500.0
const GAP_Y_MIN = 205.0
const GAP_Y_MAX = 435.0

var next_icicle_x = 900.0

var icicle_list = []


@onready var player = $Node2D/Player
@onready var borders = $borders

func _process(delta: float) -> void:
	borders.position.x = player.position.x
	
	while next_icicle_x < player.position.x + SPAWN_AHEAD:
		spawn_icicles(next_icicle_x)
		next_icicle_x += SPACING
		
		if icicle_list.size() > 0 and icicle_list[0].position.x < player.position.x - 1000.0:
			icicle_list.pop_front().queue_free()

func spawn_icicles(x:float) -> void:
	var icicles = icicles_scene.instantiate()
	icicles.position = Vector2(x, randf_range(GAP_Y_MIN, GAP_Y_MAX))
	add_child(icicles)
	icicle_list.append(icicles)
