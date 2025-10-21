extends Control

@onready var icon = $Icon
@onready var char_name = $Name
@onready var health = $Health
@onready var damage = $HBoxContainer/Damage
@onready var speed = $HBoxContainer/Speed

@export var skill_infos: Array[Control]

signal char_info_clicked()

func update_display(character: Character):
	icon.texture = character.icon
	char_name.text = character.char_name
	health.text = "%d/%d" % [character.health, character.max_health]
	damage.text = "대미지 : %d" % [character.damage]
	speed.text = "속도 : %d" % [character.speed]
	
	for index in skill_infos.size():
		skill_infos[index].update_display(character.skills[index])
	

func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.is_released():
			char_info_clicked.emit()
	
