extends Control

@onready var money_label := $"Money!!!"
@onready var TO_DO_list := $"TO-DO"
@onready var TO_DO_button := $"TO-DO Button"

func _on_todo_button_pressed() -> void:
	TO_DO_list.show()

func _on_game_gui_hide() -> void:
	TO_DO_list.hide()

func _on_game_cash_update(cash: Variant) -> void:
	money_label.text = str(cash)
