extends Area2D

func _physics_process(delta: float) -> void:
	position.x += Global.wall_move
	update_level()

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		body.queue_free()
		Global.lives = Global.lives - 1
		Global.died = true
	if body.is_in_group("Object"):
		body.queue_free()

func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("Object"):
		area.queue_free()

func update_level():
	if Global.quota_reached == true:
		position.x = Global.wall_startpoint
		#Global.wall_speed = Global.wall_speed * 2
		#Global.wall_move = Global.wall_move * 1.5
