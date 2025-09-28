extends CharacterBody2D

# Respawn position (set in inspector or manually)
@export var respawn_position: Vector2 = Vector2.ZERO

func _on_body_entered(body: Node) -> void:
	if body.is_in_group("Player"):  # safer check
		# Reset player position
		body.global_position = respawn_position
		# Reset velocity so player doesn't keep falling
		if body.has_variable("velocity"):
			body.velocity = Vector2.ZERO
