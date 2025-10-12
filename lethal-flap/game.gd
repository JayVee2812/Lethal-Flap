extends Node2D


func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)
	get_tree().paused = true

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("escape"):
		get_tree().quit()
	
	
	if Global.isDead ==  true:
		get_tree().reload_current_scene()
		Global.goal = false
		Global.died = true
		Global.isDead = false
		Global.scrap = 0
		Global.wall_move = 0.5
		Global.speed = -7
		Global.quota = Global.base_quota
