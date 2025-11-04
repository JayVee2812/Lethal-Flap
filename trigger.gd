extends Area2D



func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("Enemy"):
		if Global.died == true:
			Global.flag_pole = false
			Global.goal = false
		elif Global.died == false:
			Global.goal = true
	
