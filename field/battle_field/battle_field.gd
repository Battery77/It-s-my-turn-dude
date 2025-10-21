extends Node2D

@export var player_units: Array[Node2D]
@export var enemy_units: Array[Node2D]

var units: Array[Node2D]

func _ready() -> void:
	units = player_units + enemy_units
	for index in units.size():
		units[index].char_mouse_entered.connect(char_mouse_entered)
		units[index].char_mouse_exited.connect(char_mouse_exited)
		units[index].char_mouse_clicked.connect(char_mouse_clicked)
	

func char_mouse_entered():
	GlobalSignal.battle_char_mouse_entered.emit()
	

func char_mouse_exited():
	GlobalSignal.battle_char_mouse_exited.emit()
	

func char_mouse_clicked(char_data):
	GlobalSignal.battle_char_clicked.emit(char_data)
	
