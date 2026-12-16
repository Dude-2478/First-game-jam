extends AnimatedSprite2D

signal purchase(valuable, position)

var interest: int = 0
var max_interest: int = 5
var SPEED: int = 200
var valuable: int = 10

var evil : bool = false

var clickable : bool:
	set(value):
		clickable = value
		$Area2D.input_pickable = value

func _ready():
	max_interest = randi_range(5, 15)
	SPEED = randi_range(100, 175)
	valuable = randi_range(10, 20)

func clicked(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT and get_viewport_rect().has_point(event.position):
		interest += 1

func _process(delta:float):
	print(max_interest)
	var velocity = Vector2.ZERO
	
	if interest >= max_interest and (Vector2(320, 320) - position).length() < (Vector2(672, position.y) - position).length():
		velocity = (Vector2(320, 320) - position).normalized()
	else:
		velocity = (Vector2(672, position.y) - position).normalized()
	
	if interest >= max_interest and (velocity * delta * SPEED).length() > (Vector2(320, 320) - position).length():
		position = Vector2(320,320)
		enter_shop(valuable, Vector2(320,320))
		
	elif (velocity * delta * SPEED).length() > (Vector2(672, position.y) - position).length():
		position = Vector2(672, position.y)
		queue_free()
	
	position += velocity * delta * SPEED

func enter_shop(valuable, position):
	hide()
	set_process(false)
	await get_tree().create_timer(0.6).timeout
	purchase.emit(valuable, position)
	show()
	set_process(true)
	interest = -1
	clickable = false
