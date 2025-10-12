extends Label

func _ready() -> void:
	visible = false

func _process(delta: float) -> void:
	reached_quota()

func reached_quota():
	if Global.quota_reached == true:
		visible = true
		text = "QUOTA REACHED!"
		await get_tree().create_timer(5).timeout
		Global.quota_reached = false
	if Global.quota_reached == false:
		visible = false
