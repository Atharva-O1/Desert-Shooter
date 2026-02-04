extends Area2D

@export var speed := 120.0
@export var max_health := 3

var health := 0
var player: Node2D

func _ready():
	health = max_health
	player = get_tree().get_first_node_in_group("player")

func _process(delta):
	if player == null:
		return

	var to_player = player.global_position - global_position
	var distance = to_player.length()

	if distance < 8:  # tweak between 6–12 if needed
		return

	var dir = to_player.normalized()
	global_position += dir * speed * delta
