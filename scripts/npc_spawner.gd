extends Node

var npc_preload = preload('res://scenes/npc.tscn')

var time_of_day := true

@export var level : int

func spawnNPC():
	var npc = npc_preload.instantiate()
	npc.position = Vector2(-32, randf_range(312,328))
	npc.connect('purchase', get_parent().money_update)
	$".".add_child(npc)
	
func _on_day_night_cycle_daytime_change(day_time: Variant) -> void:
	time_of_day = day_time

func _on_timer_timeout() -> void:
	spawnNPC()
	$Timer.start(randf_range(1, 2))
