extends Area2D



func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("trig"):
		Global.wave_counter = Global.wave_counter + 1
		area.queue_free()
		print(Global.wave_counter)
