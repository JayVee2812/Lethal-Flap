extends Line2D


func _process(delta: float) -> void:
	var tween = get_tree().create_tween()
	if self.width == 0:
		tween.tween_property(self,"width" , 10.0, 1.5)
		self.width = 10
	if self.width == 10:
		tween.tween_property(self,"width" , 0, 1.5)
		self.width = 0
