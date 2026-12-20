extends AnimatedSprite2D

signal purchase(valuable, position)

var interest: float = 0
var max_interest: float
var SPEED: int
var valuable: int
var rich : bool
var evil : bool
var charisma : float = 1
var multiplier : float = 1.0

var clickable : bool:
	set(value):
		clickable = value
		$Area2D.input_pickable = value

func _ready():
	if evil:
		$AngrySign.visible = true
		max_interest = 0.0
		valuable = int(randi_range(-40, -20) * multiplier)
		SPEED = randi_range(175, 250)
		clickable = false
	elif rich:
		$MoneySign.visible = true
		$MoneySign2.visible = true
		clickable = true
		valuable = int(randi_range(40, 60) * multiplier)
		max_interest = randf_range(8,12)
		SPEED = randi_range(100, 125)
		$TextureProgressBar.max_value = max_interest
	else:
		var procent = randf_range(0, 1)
		if procent > 0.1:
			$MoneySign.visible = true
			valuable = int(randi_range(15, 20) * multiplier)
			max_interest = randf_range(8,12)
			clickable = true
			$TextureProgressBar.max_value = max_interest
			SPEED = randi_range(100, 150)
		elif procent > 0.6:
			valuable = int(randi_range(8, 12) * multiplier)
			max_interest = 0
			clickable = false
			SPEED = randi_range(100, 175)
		else:
			interest = -1
			clickable = false
			SPEED = randi_range(100, 175)

@warning_ignore("unused_parameter")
func clicked(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT and get_viewport_rect().has_point(event.position):
		interest += charisma
		if not $AnimationPlayer.is_playing() and $TextureProgressBar.modulate != Color(1,1,1,1):
			$AnimationPlayer.play("progressbarsmooth")
		$TextureProgressBar.value = interest
		$TextureProgressBar/Timer.stop()
		$TextureProgressBar/Timer.start()
		

func _process(delta:float):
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
	if get_parent().get_parent().get_node('Interactable').get_node('Door').get('state'):
		hide()
		set_process(false)
		await get_tree().create_timer(1).timeout
		purchase.emit(valuable, position - Vector2(0, 100))
		interest = -1
		clickable = false
		position.y = randi_range(312,320)
		show()
		set_process(true)
	else:
		interest = -1
		clickable = false
	


func _on_timer_timeout() -> void:
	if not $AnimationPlayer.is_playing() and $TextureProgressBar.modulate == Color(1,1,1,1):
		$AnimationPlayer.play_backwards("progressbarsmooth",)
