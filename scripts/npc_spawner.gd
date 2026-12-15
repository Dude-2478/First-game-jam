extends Node

var npc_preload = preload('res://scenes/npc.tscn')

var time_of_day := true:
	set(value):
		time_of_day = value
		$"../CanvasLayer/Lights".visible = not value

func spawnNPC():
	var npc = npc_preload.instantiate()
	npc.position = Vector2(-32, randf_range(312,328))
	$".".add_child(npc)
	
func _on_day_night_cycle_daytime_change(day_time: Variant) -> void:
	time_of_day = day_time

func _on_timer_timeout() -> void:
	spawnNPC()
	$Timer.start(randf_range(3, 10))
