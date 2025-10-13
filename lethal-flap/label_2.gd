extends Label


func _physics_process(delta: float) -> void:
	text = "Quota: " + str(Global.scrap) + " / " + str(Global.quota)

func set_quota():
	if Global.quota == Global.scrap:
		if Global.quota < Global.base_quota + Global.quota_increment:
			Global.quota = Global.quota + Global.quota_increment
		elif Global.quota > Global.base_quota + Global.quota_increment:
			Global.quota = Global.quota + (Global.quota_increment * Global.quota_multiplier)
