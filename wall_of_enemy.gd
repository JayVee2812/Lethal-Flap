extends Area2D

func _physics_process(delta: float) -> void:
	if Global.wave_counter >= Global.waves:
		position.x += Global.wall_move
	if Global.isDead == true:
		position.x += Global.wall_speed
		Global.wall_move = 50
	if Global.stopped == true:
		Global.wall_move = 0
		Global.wall_speed = 0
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
