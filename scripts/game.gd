extends Node2D

var money : int = 0
var click_strength : int = 1

func _ready() -> void:
	pass # Replace with function body.


func _process(delta: float) -> void:
	
	if Input.is_action_just_pressed('Click'):
		money += click_strength
