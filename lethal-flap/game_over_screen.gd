extends Label

func _ready() -> void:
	visible = false

func _process(delta: float) -> void:
	if Global.isDead == true:
		visible = true
		text = "YOU FAILED TO MEET QUOTA.\nYOU HAVE BEEN FIRED!\nFINAL SCORE:\n" + str(Global.bank)
		if Global.wall_move > 0:
			Global.wall_move = 50
			
		
