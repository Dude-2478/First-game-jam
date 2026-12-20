extends Control

var help_state : bool = false
func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/game.tscn")



func _on_exit_button_pressed() -> void:
	get_tree().quit()


func _on_help_button_pressed() -> void:
	$Help.visible = not help_state
	help_state = not help_state
