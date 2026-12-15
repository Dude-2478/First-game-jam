extends Node2D

signal gui_hide

@onready var click_vfx_preload = preload('res://scenes/click_vfx.tscn')
@onready var vfx := $CanvasLayer/VFX
@onready var UI := $CanvasLayer/UI

var time_of_day := true:
	set(value):
		time_of_day = value
		$CanvasLayer/Lights.visible = not value

var cash : int = 0:
	set(value):
		cash = value
		UI.set('cash', cash)

var click_strength : int = 1

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if time_of_day:
			cash += click_strength
			var click_vfx = click_vfx_preload.instantiate()
			click_vfx.position = get_global_mouse_position() + Vector2(randf_range(-20.0,20.0), randf_range(-20.0,20.0))
			click_vfx.set('pay_off', click_strength)
			vfx.add_child(click_vfx)
		gui_hide.emit()
	
	
		

func _on_day_night_cycle_daytime_change(day_time: Variant) -> void:
	time_of_day = day_time
