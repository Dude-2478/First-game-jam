extends Label

@export var pay_off: int

func _ready() -> void:
	if pay_off > 0:
		text = "+"+str(pay_off)
		add_theme_color_override('font_color', Color(0.957, 0.839, 0.183, 1.0))
	else:
		text = str(pay_off)
		add_theme_color_override('font_color', Color(0.949, 0.188, 0.145, 1.0))
	
	$AnimationPlayer.play("+money_vfx")
	await get_tree().create_timer(0.4).timeout
	queue_free()
	
