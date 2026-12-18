extends Sprite2D

signal open_ui()

func _on_day_night_cycle_daytime_change(time_of_day: Variant) -> void:
	$Area2D.input_pickable = time_of_day


func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_RIGHT:
		$Area2D.input_pickable = false
		open_ui.emit()


func _on_ui_disable(state: bool) -> void:
	$Area2D.input_pickable = true
