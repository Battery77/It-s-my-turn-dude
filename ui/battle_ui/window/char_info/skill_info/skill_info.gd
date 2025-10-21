extends Control

@onready var icon = $Icon
@onready var skill_name = $VBoxContainer/Name
@onready var damage_ratio = $VBoxContainer/DamageRatio
@onready var cast_time = $VBoxContainer/CastTime
@onready var cooldown = $VBoxContainer/Cooldown

func update_display(skill: Skill):
	icon.texture = skill.icon
	skill_name.text = skill.skillName
	damage_ratio.text = "대미지 계수 : %d" % [skill.damage_ratio]
	cast_time.text = "시전 시간 : %.1f" % [skill.cast_time]
	cooldown.text = "쿨타임 : %.1f" % [skill.cooldown_time]
	
