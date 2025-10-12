extends Area2D

func _physics_process(delta: float) -> void:
	position.x += Global.speed
	rotate(deg_to_rad(5))


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		Global.scrap = Global.scrap + Global.rand_val
		queue_free()
