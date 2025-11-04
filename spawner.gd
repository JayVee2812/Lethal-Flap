extends Node2D

#@export var vert_speed = Vector2(0, 500)
const scrap = preload("res://scrap.tscn")
const asteroid = preload("res://asteroid.tscn")
const goal = preload("res://goal.tscn")
const trigger = preload("res://trigger_point.tscn")
var pos

var sr_min = 0
var sr_max = 10
var rt_min = 0.5
var rt_max = 3

var rand_skip

var rand_val
var spawner_pos
var counter = 0

var wave_val
var quota_wave_max = 17
var chance


func _ready() -> void:
	spawner_pos = [$Marker2D.global_position, $Marker2D2.global_position, $Marker2D3.global_position, $Marker2D4.global_position, $Marker2D5.global_position]
	$Timer.start(Global.spawn_rate)
#	velocity = vert_speed


func _physics_process(delta: float) -> void:
	pos = $Marker2D.global_position


func _on_timer_timeout() -> void:
	rand_skip = randi_range(0 , 4)
	spawn_object()
	$Timer.start(Global.spawn_rate)



func spawn_object():
	var new_trig = trigger.instantiate()
	new_trig.position = $Marker2D6.position
	add_child(new_trig)
	
	if Global.goal == true:
		var new_goal = goal.instantiate()
		new_goal.position = $Marker2D6.position
		add_child(new_goal)
		Global.goal = false
	else:
		for i in range(spawner_pos.size()):
			if i == rand_skip:
				asign_scrap_value() 
				var new_scrap = scrap.instantiate()
				new_scrap.position = spawner_pos[i]
				new_scrap.get_node("Sprite2D").texture = Global.scrap_sprites[Global.rand_scrap]
				new_scrap.scrap_val = Global.rand_val + wave_val
				add_child(new_scrap)
				Global.add_scrap = false
				continue
			else:
				var new_asteroid = asteroid.instantiate()
				new_asteroid.position = spawner_pos[i]
				add_child(new_asteroid)



func asign_scrap_value():
	scrap_probaility()
	wave_val = Global.quota / Global.waves 
	if Global.rand_scrap == 0 :
		Global.rand_val = 0
	elif Global.rand_scrap == 1:
		Global.rand_val = 1
	elif Global.rand_scrap == 2:
		Global.rand_val = 1
	elif Global.rand_scrap == 3:
		Global.rand_val = 1
	elif Global.rand_scrap == 4:
		Global.rand_val = 3 
	elif Global.rand_scrap == 5:
		Global.rand_val = 3
	elif Global.rand_scrap == 6:
		Global.rand_val = 7
	elif Global.rand_scrap == 7:
		Global.rand_val = 10

func scrap_probaility():
	chance = randi_range(1,10)
	if chance <= Global.rare_item:
		chance = randi_range(1,10)
		if chance <= Global.rare_item :
			Global.rand_scrap = randi_range(6,7)
		else:
			Global.rand_scrap = randi_range(3,5)
	else:
		Global.rand_scrap = randi_range(0,2)
