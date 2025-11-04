extends Area2D

var invibility_time = 1

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		health()
		$Timer.start(invibility_time)
		

func _on_timer_timeout() -> void:
	if has_overlapping_bodies() == true:
		health()
		Global.dying = true
		$Timer.start(invibility_time)


func health():
	if Global.health > Global.laser_damage:
		Global.health = Global.health - Global.laser_damage
	else:
		Global.health = Global.health - Global.health
