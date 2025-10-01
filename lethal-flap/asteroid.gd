extends Area2D


func _physics_process(delta: float) -> void:
	position.x += Global.speed
	rotate(deg_to_rad(5))

func _on_body_entered(body: Node2D) -> void:
	if Global.scrap != 0 :
		Global.scrap = Global.scrap - 1
	queue_free()
