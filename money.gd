extends Label

var balance = 0
var divisable = 3


func _physics_process(delta: float) -> void:
	set_bank()
	text = "MONEY: $ " + str(Global.bank)
	
func set_bank():
	if Global.quota_reached == true:
		if Global.s_hold > Global.q_hold:
			balance = Global.s_hold - Global.q_hold
		Global.bank = Global.b_hold + Global.q_hold + balance
