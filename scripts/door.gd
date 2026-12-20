extends AnimatedSprite2D

var state : bool = true

func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_RIGHT:
		if state:
			play(animation)
			state = false
		else:
			play_backwards(animation)
			state = true


func _on_day_night_cycle_daytime_change(time_of_day: Variant) -> void:
	var pre_frame = frame
	if animation == 'day':
		animation = 'night'
	else:
		animation = 'day'
	frame = pre_frame
