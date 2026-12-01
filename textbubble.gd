extends Control
var speed = 3
var base_y: float = 0.0
var time: float = 0.0
var player: CharacterBody2D = null

func _ready() -> void:
	player = get_tree().get_first_node_in_group("text_bubble")
	scale = Vector2(0.39, 0.39)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	base_y = player.position.y - 15
	position.x = player.position.x + 10
	time += delta
	position.y = base_y + sin(time * speed) * 2.5
