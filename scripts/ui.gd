extends Control

signal disable(state:bool)
signal money_click_upgrade_s(cost)
signal auto_click_upgrade_s(cost)
signal invite_click_upgrade_s(cost)
signal item_1_upgrade_s()
@onready var money_label := $"Cash counter/Money!!!"
@onready var TO_DO_list := $"TO-DO"
@onready var TO_DO_button := $"TO-DO Button"
@onready var bulletin_board_menu := $"BulletinBoard Menu"
@onready var pause_button: Button = $"Pause Button"
@onready var pause_menu: Panel = $"Pause Menu"
@onready var advert_menu: PanelContainer = $"Advert Menu"

@export var need_money : int 

@export var item_1_texture : Texture2D
@export var item_1_name : String

var item_1_level : int = 0
@export var max_item_1_level : int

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

func _ready():
	$"TO-DO/VBoxContainer/money/Label".text = 'Earn ' + str(need_money) + ' for living'
	$"Advert Menu/VBoxContainer/HBoxContainer/TextureRect".texture = item_1_texture
	$"Advert Menu/VBoxContainer/HBoxContainer/VBoxContainer2/Label".text = item_1_name
	
func _on_todo_button_pressed() -> void:
	if item_1_level == max_item_1_level:
		$"TO-DO/VBoxContainer/items/CheckBox".button_pressed = true
	if click_level == max_click_level:
		$"TO-DO/VBoxContainer/work/CheckBox".button_pressed = true
	if invite_level == max_invite_level:
		$"TO-DO/VBoxContainer/charisma/CheckBox".button_pressed = true
	if cash >= need_money:
		$"TO-DO/VBoxContainer/money/CheckBox".button_pressed = true
	
	if $"TO-DO/VBoxContainer/items/CheckBox".button_pressed and $"TO-DO/VBoxContainer/work/CheckBox".button_pressed and $"TO-DO/VBoxContainer/charisma/CheckBox".button_pressed and $"TO-DO/VBoxContainer/money/CheckBox":
		$"Revolution Button".show()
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
	get_tree().change_scene_to_file("res://scenes/main.tscn")

func _on_advert_menu_pressed():
	advert_menu.show()
	
	TO_DO_button.disabled = true
	disable.emit(false)


func money_click_upgrade() -> void:
	if cash >= 5 * (10**click_level) and click_level != max_click_level:
		money_click_upgrade_s.emit(5 * 10**click_level)
		click_level += 1
		if click_level != max_click_level:
			$"BulletinBoard Menu/VBoxContainer/MoneyClick/VBoxContainer2/Label".text = 'Cost:'+ str(5 * 10**click_level)
		else:
			$"BulletinBoard Menu/VBoxContainer/MoneyClick/VBoxContainer2/Label".text = 'MAX'
	else:
		pass #play sound


func auto_click_upgrade() -> void:
	if cash >= 10 * (10**auto_click_level) and auto_click_level != max_auto_click_level:
		auto_click_upgrade_s.emit(10 * 10**auto_click_level)
		auto_click_level += 1
		if auto_click_level != max_auto_click_level:
			$"BulletinBoard Menu/VBoxContainer/AutoClick/VBoxContainer2/Label".text = 'Cost:'+ str(10 * 10**auto_click_level)
		else:
			$"BulletinBoard Menu/VBoxContainer/AutoClick/VBoxContainer2/Label".text = str('MAX')
	else:
		pass #play sound


func invite_click_upgrade() -> void:
	if cash >= 50 * (10**invite_level) and invite_level != max_invite_level:
		invite_click_upgrade_s.emit(50 * 10**invite_level)
		invite_level += 1
		if invite_level != max_invite_level:
			$"BulletinBoard Menu/VBoxContainer/InviteClick/VBoxContainer2/Label".text = 'Cost:'+ str(50 * 10**invite_level)
		else:
			$"BulletinBoard Menu/VBoxContainer/InviteClick/VBoxContainer2/Label".text = 'MAX'
	else:
		pass #play sound


func item_1_upgrade() -> void:
	if cash >= 50 * 10**item_1_level and item_1_level != max_item_1_level:
		get_parent().get_parent().set('cash', cash - 50 * 10**item_1_level)
		item_1_upgrade_s.emit()
		item_1_level += 1
		if item_1_level != max_item_1_level:
			$"Advert Menu/VBoxContainer/HBoxContainer/VBoxContainer/Label2".text = 'Cost:' + str(50 * 10**item_1_level)
		else:
			$"Advert Menu/VBoxContainer/HBoxContainer/VBoxContainer/Label2".text = 'MAX'

func _on_h_slider_drag_ended(value_changed: bool) -> void:
	AudioServer.set_bus_volume_linear(0, value_changed)

func _on_option_button_item_selected(index: int) -> void:
	match index:
		0:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
		1:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
			DisplayServer.window_set_size(Vector2i(1920,1080))
		2:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
			DisplayServer.window_set_size(Vector2i(1600, 900))
		3:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
			DisplayServer.window_set_size(Vector2i(1280,720))
		4:
			DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
			DisplayServer.window_set_size(Vector2i(640,360))


func _on_revolution_button_pressed() -> void:
	if get_tree().current_scene.name == 'game':
		get_tree().change_scene_to_file("res://scenes/game_2.tscn")
	else:
		get_tree().change_scene_to_file("res://scenes/end.tscn")
