extends Node

var npc_preload = preload('res://scenes/npc.tscn')

var time_of_day := true
var interest_per_click := 1.0
var multiplier : float = 1.0

func spawnNPC():
	var npc = npc_preload.instantiate()
	npc.position = Vector2(-32, randf_range(333,341))
	if not time_of_day:
		if randf_range(0, 1) > 0.5:
			npc.set('rich', true)
		elif randf_range(0, 1) > 0.7:
			npc.set('evil', true)
	npc.set('charisma', interest_per_click)
	npc.set('multiplier', multiplier)
	npc.connect('purchase', get_parent().money_update)
	$".".add_child(npc)
	
func _on_day_night_cycle_daytime_change(day_time: Variant) -> void:
	time_of_day = day_time
	$Timer.stop()
	await get_tree().create_timer(2).timeout
	$Timer.start(randf_range(1, 2))

func _on_timer_timeout() -> void:
	spawnNPC()
	$Timer.start(randf_range(1, 2))

func _on_ui_invite_click_upgrade_s(cost) -> void:
	interest_per_click += 0.5


func _on_ui_item_1_upgrade_s() -> void:
	multiplier += 0.2


func _on_ui_item_2_upgrade_s() -> void:
	multiplier += 0.25


func _on_ui_item_3_upgrade_s() -> void:
	multiplier += 0.3


func _on_ui_item_4_upgrade_s() -> void:
	multiplier += 0.35
