extends Area2D



func _on_body_entered(body:Area2D) -> void:
	get_tree().reload_current_scene()
	queue_free()
