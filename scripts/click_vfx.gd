extends Label

@export var pay_off: int

func _ready() -> void:
	text = "+"+str(pay_off)
	await get_tree().create_timer(0.2).timeout
	queue_free()
	
