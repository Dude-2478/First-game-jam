extends Control

@onready var money_label := $"Money!!!"
@onready var TO_DO_list := $"TO-DO"

func _process(delta: float) -> void:
	money_label.text = str(Game.money)

func _on_todo_button_pressed() -> void:
	TO_DO_list.show()

func _on_game_gui_hide() -> void:
	TO_DO_list.hide()
