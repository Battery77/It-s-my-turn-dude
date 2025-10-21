extends Control

@onready var char_info_window = $CharInfoWindow

var mouse_on_battle_char: bool = false
var mouse_on_char_info_window: bool = false

func _ready() -> void:
	GlobalSignal.battle_char_clicked.connect(on_char_selected)
	GlobalSignal.battle_char_mouse_entered.connect(battle_char_mouse_entered)
	GlobalSignal.battle_char_mouse_exited.connect(battle_char_mouse_exited)
	
	char_info_window.char_info_clicked.connect(char_info_clicked)
	
	char_info_window.visible = false

func on_char_selected(char_data):
	var mouse_pos = get_global_mouse_position()
	
	char_info_window.update_display(char_data)
	
	var offset = Vector2(char_info_window.size.x, char_info_window.size.y)
	var window_pos = mouse_pos - offset
	
	if window_pos.x < 20:
		window_pos.x = 20
	
	if window_pos.y < 20:
		window_pos.y = 20
	
	char_info_window.position = window_pos
	
	char_info_window.visible = true
	

func is_mouse_on_char_info_window():
	if not (mouse_on_battle_char or mouse_on_char_info_window):
		char_info_window.visible = false
	

func battle_char_mouse_entered():
	mouse_on_battle_char = true
	

func battle_char_mouse_exited():
	mouse_on_battle_char = false
	is_mouse_on_char_info_window()
	

func _on_char_info_window_mouse_entered() -> void:
	mouse_on_char_info_window = true
	

func _on_char_info_window_mouse_exited() -> void:
	mouse_on_char_info_window = false
	is_mouse_on_char_info_window()
	

func char_info_clicked():
	if mouse_on_char_info_window:
		char_info_window.visible = false
	
