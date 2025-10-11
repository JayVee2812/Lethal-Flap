extends Node2D

var fall_speed = 10
var jump_height = 20
var isJumping = false
var player_rotation


func _physics_process(delta: float) -> void:
	if Input.is_action_pressed("ui_accept"):
		isJumping = true
	else:
		isJumping = false
