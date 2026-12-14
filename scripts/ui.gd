extends Control

@onready var money_label := $"Money!!!"
@onready var TO_DO_list := $"TO-DO"
@onready var TO_DO_button := $"TO-DO Button"
@onready var bulletin_board_button := $"BulletinBoard Button"
@onready var bulletin_board_menu := $"BulletinBoard Menu"

func _on_game_cash_update(cash: Variant) -> void:
	money_label.text = str(cash)

func _on_todo_button_pressed() -> void:
	TO_DO_list.show()
	
	TO_DO_button.disabled = true
	bulletin_board_button.disabled = true

func _on_game_gui_hide() -> void:
	TO_DO_list.hide()
	bulletin_board_menu.hide()
	
	TO_DO_button.disabled = false
	bulletin_board_button.disabled = false

func _on_bulletin_board_button_pressed() -> void:
	bulletin_board_menu.show()
	
	TO_DO_button.disabled = true
	bulletin_board_button.disabled = true
