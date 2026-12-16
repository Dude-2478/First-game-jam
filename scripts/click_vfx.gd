extends Label

@export var pay_off: int

func _ready() -> void:
	if pay_off > 0:
		text = "+"+str(pay_off)
		add_theme_color_override('font_color', Color(0.30,0.99,0.45, 1.00))
	else:
		text = str(pay_off)
		add_theme_color_override('font_color', Color(0.949, 0.188, 0.145, 1.0))
	
	$AnimationPlayer.play("+money_vfx")
	await get_tree().create_timer(0.4).timeout
	queue_free()
	
