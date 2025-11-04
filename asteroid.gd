extends Area2D

func _physics_process(delta: float) -> void:
	position.x += Global.speed
	rotate(deg_to_rad(5))

func _on_body_entered(body: Node2D) -> void:
	if Global.scrap != 0 && Global.scrap >= Global.scrap_points:
		Global.scrap = Global.scrap - Global.scrap_points
	elif Global.scrap != 0 && Global.scrap < Global.scrap_points:
		Global.scrap = 0
	if Global.easy == false:
		Global.health = Global.health - Global.asteriod_damage
	
	if body.is_in_group("Player") and Global.health <= 0:
			Global.health = Global.min_hp
			body.queue_free()
	
	queue_free()
