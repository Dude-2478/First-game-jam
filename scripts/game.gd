extends Node2D

signal gui_hide
signal cash_update(cash)

@onready var click_vfx_preload = preload('res://scenes/click_vfx.tscn')
@onready var vfx := $CanvasLayer/VFX

var cash : int = 0
var click_strength : int = 1

func _ready() -> void:
	pass

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		cash += click_strength
		var click_vfx = click_vfx_preload.instantiate()
		click_vfx.position = get_global_mouse_position() + Vector2(randf_range(-20.0,20.0), randf_range(-20.0,20.0))
		vfx.add_child(click_vfx)
		gui_hide.emit()
		cash_update.emit(cash)


func _on_day_night_cycle_daytime_change(day_time: Variant) -> void:
	$CanvasLayer/Lights.visible = not day_time
