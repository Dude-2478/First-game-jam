extends Control

signal disable(state:bool)
signal money_click_upgrade_s(cost)
signal auto_click_upgrade_s(cost)
signal invite_click_upgrade_s(cost)

@onready var money_label := $"Cash counter/Money!!!"
@onready var TO_DO_list := $"TO-DO"
@onready var TO_DO_button := $"TO-DO Button"
@onready var bulletin_board_menu := $"BulletinBoard Menu"
@onready var pause_button: Button = $"Pause Button"
@onready var pause_menu: Panel = $"Pause Menu"
@onready var advert_menu: PanelContainer = $"Advert Menu"

var cash := 0:
	set(value):
		cash = value
		money_label.text = str(cash)

var click_level:int = 0
var invite_level:int = 0
var auto_click_level:int = 0

@export var max_click_level : int
@export var max_invite_level:int
@export var max_auto_click_level:int

func _on_todo_button_pressed() -> void:
	TO_DO_list.show()
	
	TO_DO_button.disabled = true
	disable.emit(false)
	
func _on_game_gui_hide(bulletin_board, to_do_list,advert_poster) -> void:
	if to_do_list:
		TO_DO_list.hide()
	if bulletin_board:
		bulletin_board_menu.hide()
	if advert_poster:
		advert_menu.hide()
	
	TO_DO_button.disabled = false
	disable.emit(true)

func _on_pause_button_pressed() -> void:
	get_tree().paused = true
	pause_menu.show()
	pause_button.hide()

func _on_resume_button_pressed() -> void:
	get_tree().paused = false
	pause_menu.hide()
	pause_button.show()

func _on_bulletin_board_pressed() -> void:
	bulletin_board_menu.show()
	
	TO_DO_button.disabled = true

func _on_leave_button_pressed() -> void:
	get_tree().quit()

func _on_advert_menu_pressed():
	advert_menu.show()
	
	TO_DO_button.disabled = true
	disable.emit(false)


func money_click_upgrade() -> void:
	if cash >= 5 * (10**click_level):
		money_click_upgrade_s.emit(5 * 10**click_level)
		click_level += 1
	else:
		pass #play sound


func auto_click_upgrade() -> void:
	if cash >= 5 * (10**auto_click_level):
		auto_click_upgrade_s.emit(5 * 10**auto_click_level)
		auto_click_level += 1
	else:
		pass #play sound


func invite_click_upgrade() -> void:
	if cash >= 100 * (10**invite_level):
		invite_click_upgrade_s.emit(5 * 10**invite_level)
		invite_level += 1
	else:
		pass #play sound
