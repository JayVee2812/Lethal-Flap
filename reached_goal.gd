extends Label

var max_lives = 3

func _ready() -> void:
	visible = true
	text = "LIVES: \nHEALTH: "
	lives_left()

func _process(delta: float) -> void:
	reached_quota()
	

func reached_quota():
	if Global.quota_reached == true:
		$Sprite2D.visible = false
		$Sprite2D2.visible = false
		$Sprite2D3.visible = false
		text = "QUOTA REACHED!"
		await get_tree().create_timer(5).timeout
		Global.quota_reached = false
	elif Global.quota_reached == false:
		text = "LIVES: \nHEALTH: "
		lives_left()




func lives_left():
	if Global.lives == max_lives:
		$Sprite2D.visible = true
		$Sprite2D2.visible = true
		$Sprite2D3.visible = true
	elif Global.lives == max_lives - 1:
		$Sprite2D.visible = true
		$Sprite2D2.visible = true
		$Sprite2D3.visible = false
	elif Global.lives == max_lives - 2:
		$Sprite2D.visible = true
		$Sprite2D2.visible = false
		$Sprite2D3.visible = false
	else:
		$Sprite2D.visible = false
		$Sprite2D2.visible = false
		$Sprite2D3.visible = false
