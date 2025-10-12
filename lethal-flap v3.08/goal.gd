extends Area2D

var max_speed = 20


func _physics_process(delta: float) -> void:
	position.x += Global.speed

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		print("HIT HIM: " , body.name)
		Global.flag_pole = true
		if Global.scrap >= Global.quota:
			Global.s_hold = Global.scrap
			Global.q_hold = Global.quota
			Global.quota_reached = true
			if Global.speed <= max_speed:
				Global.speed = Global.speed - 1
				Global.wall_move = Global.wall_move + 0.1
			Global.scrap = 0
			Global.quota = Global.quota * 1.5
			queue_free()
		elif Global.scrap < Global.quota:
			Global.isDead = true
			body.queue_free()
			
		
