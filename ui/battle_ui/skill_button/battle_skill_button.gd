extends TextureButton

@onready var time_container = $TimeContainer

func _ready() -> void:
	time_container.visible = false

func _on_mouse_entered() -> void:
	z_index = 1
	scale = Vector2(1.1, 1.1)
	time_container.visible = true
	

func _on_mouse_exited() -> void:
	z_index = 0
	scale = Vector2(1, 1)
	time_container.visible = false
	
