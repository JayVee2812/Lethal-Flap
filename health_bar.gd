extends Node2D

func _process(delta: float) -> void:
	$ProgressBar.value = Global.health
	if Global.quota_reached == true:
		Global.health = 100
