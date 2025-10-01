extends CharacterBody2D

var fall_speed = 5
var jump_height = 20
var isJumping = false
var player_rotation


func _physics_process(delta: float) -> void:
	if Input.is_action_pressed("ui_accept"):
		isJumping = true
		move_and_collide(Vector2(0,-jump_height))
	else:
		isJumping = false
		move_and_collide(Vector2(0,fall_speed))
