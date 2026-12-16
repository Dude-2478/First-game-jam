extends AnimatedSprite2D

signal purchase(valuable, position)

var interest: int = 0
var max_interest: int = 5
var SPEED: int = 200
var valuable: int = 10
var multiplier : int = 3
var evil : bool

var clickable : bool:
	set(value):
		clickable = value
		$Area2D.input_pickable = value

func _ready():
	@warning_ignore("integer_division")
	max_interest = randi_range(5, 8) * multiplier / 3
	SPEED = randi_range(100, 175)
	valuable = randi_range(10, 20) * multiplier
	$TextureProgressBar.max_value = max_interest
	

@warning_ignore("unused_parameter")
func clicked(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT and get_viewport_rect().has_point(event.position):
		interest += 1
		if not $AnimationPlayer.is_playing() and $TextureProgressBar.modulate != Color(1,1,1,1):
			$AnimationPlayer.play("progressbarsmooth")
		$TextureProgressBar.value = interest
		$TextureProgressBar/Timer.stop()
		$TextureProgressBar/Timer.start()
		

func _process(delta:float):
	print(max_interest)
	var velocity = Vector2.ZERO
	
	if interest >= max_interest and position.x <= 320:
		velocity = (Vector2(320, 320) - position).normalized()
	else:
		if position.x > 320:
			clickable = false
		velocity = (Vector2(672, position.y) - position).normalized()
	
	if interest >= max_interest and (velocity * delta * SPEED).length() > (Vector2(320, 320) - position).length():
		position = Vector2(320,320)
		enter_shop(valuable, Vector2(320,320))
		
	elif (velocity * delta * SPEED).length() > (Vector2(672, position.y) - position).length():
		position = Vector2(672, position.y)
		queue_free()
	
	
	position += velocity * delta * SPEED

@warning_ignore("shadowed_variable", "shadowed_variable_base_class")
func enter_shop(valuable, position):
	hide()
	set_process(false)
	await get_tree().create_timer(1).timeout
	purchase.emit(valuable, position)
	interest = -1
	clickable = false
	show()
	set_process(true)
	
	


func _on_timer_timeout() -> void:
	if not $AnimationPlayer.is_playing() and $TextureProgressBar.modulate == Color(1,1,1,1):
		$AnimationPlayer.play_backwards("progressbarsmooth",)
