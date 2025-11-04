extends Node2D


func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)
	get_tree().paused = true

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("escape"):
		get_tree().quit()
	
	if Global.lives >= 0 and Global.died == true:
		redo()
		Global.select_difficulty = false
		Global.flag_pole = false
		Global.died = false
		Global.scrap = 0
		Global.wall_move = Global.w_move_hold
		Global.health = 100
		Global.wave_counter = 0
	
	elif Global.isDead ==  true:
		if Global.game_over == true:
			redo()
			Global.select_difficulty = true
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
			Global.stopped = false
			Global.wave_counter = 0
			Global.wall_speed = 50
		

func redo():
	get_tree().change_scene_to_file("res://game.tscn")
