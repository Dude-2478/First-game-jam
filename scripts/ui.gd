extends Control

@onready var money_label := $"Money!!!"
@onready var TO_DO_list := $"TO-DO"
@onready var TO_DO_button := $"TO-DO Button"
@onready var pause_button := $"Pause Button"
@onready var pause_menu := $"Pause Menu"
@onready var bulletin_board_button := $"BulletinBoard Button"
@onready var bulletin_board_menu := $"BulletinBoard Menu"

func _on_game_cash_update(cash: Variant) -> void:
	money_label.text = str(cash)

func _on_todo_button_pressed() -> void:
	TO_DO_list.show()
	
	pause_button.disabled = true
	TO_DO_button.disabled = true
	bulletin_board_button.disabled = true

func _on_game_gui_hide() -> void:
	TO_DO_list.hide()
	pause_menu.hide()
	bulletin_board_menu.hide()
	
	pause_button.disabled = false
	TO_DO_button.disabled = false
	bulletin_board_button.disabled = false

func _on_pause_button_pressed() -> void:
	pause_menu.show()
	
	pause_button.disabled = true
	TO_DO_button.disabled = true
	bulletin_board_button.disabled = true

func _on_bulletin_board_button_pressed() -> void:
	bulletin_board_menu.show()
	
	pause_button.disabled = true
	TO_DO_button.disabled = true
	bulletin_board_button.disabled = true
