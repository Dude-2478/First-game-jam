extends Button

func _on_day_night_cycle_daytime_change(time_of_day: Variant) -> void:
	disabled = not time_of_day
	
