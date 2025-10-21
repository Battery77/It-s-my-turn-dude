extends TextureButton

func _on_mouse_entered() -> void:
	z_index = 1
	scale = Vector2(1.1, 1.1)
	

func _on_mouse_exited() -> void:
	z_index = 0
	scale = Vector2(1, 1)
	
