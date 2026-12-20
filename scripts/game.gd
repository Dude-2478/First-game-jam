extends Node2D

signal gui_hide(bulletin_board:bool, to_do_list: bool,advert_poster:bool)

@onready var click_vfx_preload = preload('res://scenes/click_vfx.tscn')

@onready var vfx := $CanvasLayer/VFX
@onready var UI := $CanvasLayer/UI
@onready var lights: Sprite2D = $Background/Lights

var time_of_day := true:
	set(value):
		time_of_day = value
		if value:
			$AnimationPlayer.play_backwards("light_anim")
		else:
			$AnimationPlayer.play("light_anim")

var cash : int = 0:
	set(value):
		#if value < 0:
		#	cash = 0
		#else:
		cash = value
		
		UI.set('cash', cash)

var click_strength : int = 1
var auto_click_strength : int = 0

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if time_of_day:
			money_update(click_strength, get_global_mouse_position())
		
		gui_hide.emit(true, true, true)

func _on_day_night_cycle_daytime_change(day_time: Variant) -> void:
	time_of_day = day_time
	gui_hide.emit(true, false, true)

func money_update(value, position):
	cash += value
	var click_vfx = click_vfx_preload.instantiate()
	click_vfx.position =  position + Vector2(randf_range(-20.0,20.0), randf_range(-20.0,20.0))
	click_vfx.set('pay_off', value)
	vfx.add_child(click_vfx)


func _on_ui_auto_click_upgrade_s(cost) -> void:
	cash -= cost
	if auto_click_strength > 0:
		auto_click_strength += 1
	else:
		auto_click_strength += 1
		$"AutoClick timer".start()

func _on_ui_money_click_upgrade_s(cost) -> void:
	cash -= cost
	click_strength += 1

func _on_ui_invite_click_upgrade_s(cost: Variant) -> void:
	cash -= cost

func _on_auto_click_timer_timeout() -> void:
	money_update(auto_click_strength, Vector2(randi_range(212,428),randi_range(264,328)))
