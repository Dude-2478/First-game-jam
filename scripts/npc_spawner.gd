extends Node

var npc_preload = preload('res://scenes/npc.tscn')

var time_of_day := true

@export var level : int

func spawnNPC():
	var npc = npc_preload.instantiate()
	npc.position = Vector2(-32, randf_range(312,328))
	if not time_of_day:
		if randf_range(0, 1) > 0.6:
			npc.set('multiplier', 6)
			npc.set('clickable', true)
		else:
			npc.set('evil', true)
			npc.set('clickable', false)
			npc.set('multiplier', -2)
	npc.connect('purchase', get_parent().money_update)
	$".".add_child(npc)
	
func _on_day_night_cycle_daytime_change(day_time: Variant) -> void:
	time_of_day = day_time
	$Timer.stop()
	await get_tree().create_timer(1).timeout
	$Timer.start(randf_range(1, 2))

func _on_timer_timeout() -> void:
	spawnNPC()
	$Timer.start(randf_range(1, 2))
