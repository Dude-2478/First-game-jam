extends Node2D

signal gui_hide

var money : int = 0
var click_strength : int = 1

func _ready() -> void:
	pass

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		money += click_strength
		gui_hide.emit()
