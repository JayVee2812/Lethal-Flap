extends Node2D


func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)
	get_tree().paused = true

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("escape"):
		get_tree().quit()
	
	if Global.lives >= 0 and Global.died == true:
		redo()
		Global.died = false
		Global.scrap = 0
		Global.wall_move = Global.w_move_hold
		Global.health = 100
	
	elif Global.isDead ==  true:
		if Global.game_over == true:
			redo()
			Global.lives = 3
			Global.died = false
			Global.isDead = false
			Global.goal = false
			Global.scrap = 0
			Global.wall_move = 0.5
			Global.speed = -7
			Global.rare_item = 8
			Global.bank = 0
			Global.quota_reached = false
			Global.quota = Global.base_quota
			Global.health = 100
			Global.game_over = false
			Global.spawn_rate = 2.5
		

func redo():
	get_tree().reload_current_scene()
