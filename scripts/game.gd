extends Node

signal gui_hide

@onready var click_vfx = preload('res://scenes/click_vfx.tscn')
var money : int = 0
var click_strength : int = 1

func _ready() -> void:
	pass

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		money += click_strength
		click_vfx.instantiate()
		click_vfx.pay_off = click_strength
		
		click_vfx.position = get_global_mouse_position() + Vector2(10, -10)
		gui_hide.emit()
