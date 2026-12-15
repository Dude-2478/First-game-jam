extends AnimatedSprite2D

var interest: int = 0 
var max_interest: int = 10
var SPEED: int = 200

var clickable : bool = false:
	set(value):
		clickable = value
		$Area2D.input_pickable = false

func clicked(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT and get_viewport_rect().has_point(event.position):
		interest += 1

func _process(delta:float):
	var velocity = Vector2.ZERO
	
	if interest >= max_interest and (Vector2(320, 320) - position).length() < (Vector2(672, position.y) - position).length():
		velocity = (Vector2(320, 320) - position).normalized()
	else:
		velocity = (Vector2(672, position.y) - position).normalized()
	
	if interest >= max_interest and (velocity * delta * SPEED).length() > (Vector2(320, 320) - position).length():
		position = Vector2(320,320)
		hide()
	elif (velocity * delta * SPEED).length() > (Vector2(672, position.y) - position).length():
		position = Vector2(672, position.y)
		queue_free()
		
	
	position += velocity * delta * SPEED
