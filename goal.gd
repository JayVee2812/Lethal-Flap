extends Area2D

var min_spawn_rate = 1.75
var max_probability = 3

func _physics_process(delta: float) -> void:
	position.x += Global.speed

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		Global.flag_pole = true
		if Global.scrap >= Global.quota:
			Global.quota_reached = true
			Global.level = Global.level + 1
			Global.s_hold = Global.scrap
			Global.q_hold = Global.quota
			Global.b_hold = Global.bank
			Global.wave_counter = 0
			if Global.spawn_rate >= min_spawn_rate:
				Global.spawn_rate = Global.spawn_rate - 0.25
				print(Global.spawn_rate)
			#	Global.wall_move = Global.wall_move + 0.1
			if Global.rare_item > max_probability:
				Global.rare_item = Global.rare_item - 1
			Global.scrap = 0
			Global.quota = Global.quota * 1.5
			queue_free()
		elif Global.scrap < Global.quota and Global.flag_pole == true:
			Global.w_move_hold = Global.wall_move
			Global.wall_move = 10
			Global.flag_pole = false
