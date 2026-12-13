extends Control

@onready var money_label := $"Money!!!"
@onready var TO_DO_list := $"TO-DO"
@onready var TO_DO_button := $"TO-DO Button"
@onready var pause_button := $"Pause Button"
@onready var pause_menu := $"Pause Menu"

func _on_todo_button_pressed() -> void:
	TO_DO_list.show()
	
	pause_button.hide()
	TO_DO_button.hide()

func _on_game_gui_hide() -> void:
	TO_DO_list.hide()
	pause_menu.hide()
	
	pause_button.show()
	TO_DO_button.show()

func _on_game_cash_update(cash: Variant) -> void:
	money_label.text = str(cash)


func _on_pause_button_pressed() -> void:
	pause_menu.show()
	
	pause_button.hide()
	TO_DO_button.hide()
