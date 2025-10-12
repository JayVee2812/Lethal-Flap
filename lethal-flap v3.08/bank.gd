extends Label

var balance = 0
var divisable = 3

func _physics_process(delta: float) -> void:
	set_bank()
	text = "Bank: " + str(Global.bank)
	
func set_bank():
	if Global.quota_reached == true:
		if Global.scrap >= Global.quota:
			balance = Global.s_hold - Global.q_hold
		else:
			balance = 0
		Global.bank = (Global.q_hold/divisable) + balance
		if Global.died == true:
			Global.bank = 0
			Global.died = false
