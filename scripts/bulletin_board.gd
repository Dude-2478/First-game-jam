extends Sprite2D

signal open_gui()

func _on_day_night_cycle_daytime_change(time_of_day: Variant) -> void:
	$Area2D.input_pickable = time_of_day
	


func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	open_gui.emit()
