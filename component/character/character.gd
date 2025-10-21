extends Node2D

@onready var sprite = $Sprite

@export var char_data: Character

var is_mouse_pressed_inside: bool = false

signal char_mouse_entered()
signal char_mouse_exited()
signal char_mouse_clicked(char_data)

func _set_charData(new_char_data: Character): 
	char_data = new_char_data
	

func _on_char_mouse_area_mouse_entered() -> void:
	char_mouse_entered.emit()
	sprite.modulate = Color("#999999")
	

func _on_char_mouse_area_mouse_exited() -> void:
	char_mouse_exited.emit()
	sprite.modulate = Color("#FFFFFF")
	is_mouse_pressed_inside = false
	

func _on_char_mouse_area_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.is_pressed():
			is_mouse_pressed_inside = true
		if event.is_released() and is_mouse_pressed_inside:
			char_mouse_clicked.emit(char_data)
			is_mouse_pressed_inside = false
