extends RigidBody2D

var jump_force = 500



func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		apply_central_impulse(Vector2(0,-jump_force))
