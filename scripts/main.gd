extends Control

var help_state : bool = false
var settings_state : bool = false

func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/game.tscn")



func _on_exit_button_pressed() -> void:
	get_tree().quit()


func _on_help_button_pressed() -> void:
	$Help.visible = not help_state
	help_state = not help_state


func _on_settings_button_pressed() -> void:
	$Settings.visible = not settings_state
	settings_state = not settings_state


func _on_option_button_item_selected(index: int) -> void:
	match index:
		0:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
		1:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
			DisplayServer.window_set_size(Vector2i(1920,1080))
		2:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
			DisplayServer.window_set_size(Vector2i(1600, 900))
		3:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
			DisplayServer.window_set_size(Vector2i(1280,720))
		4:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
			DisplayServer.window_set_size(Vector2i(640,360))


func _on_h_slider_drag_ended(value_changed: bool) -> void:
	AudioServer.set_bus_volume_linear(0, value_changed)
