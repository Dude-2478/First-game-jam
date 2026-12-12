extends Control

@onready var money_label := $"Money!!!"

func _process(delta: float) -> void:
	money_label.text = str(Game.money)
	
