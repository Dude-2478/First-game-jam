extends Label

@export var pay_off: int

func _ready() -> void:
	text = "+"+str(1)
	$AnimationPlayer.play("+money_vfx")
	await get_tree().create_timer(0.4).timeout
	queue_free()
	
