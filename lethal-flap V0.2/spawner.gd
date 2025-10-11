extends Node2D

#@export var vert_speed = Vector2(0, 500)
const scrap = preload("res://scrap.tscn")
const asteroid = preload("res://asteroid.tscn")
var pos
var spawn_rate
var timer = 2
var sr_min = 0
var sr_max = 10
var rt_min = 0.5
var rt_max = 3

var rand_skip

var rand_scrap
var rand_val
var spawner_pos


func _ready() -> void:
	spawner_pos = [$Marker2D.global_position, $Marker2D2.global_position, $Marker2D3.global_position, $Marker2D4.global_position, $Marker2D5.global_position]
	$Timer.start(timer)
#	velocity = vert_speed


func _physics_process(delta: float) -> void:
	pos = $Marker2D.global_position
#	var collision_info = move_and_collide(velocity * delta)
#	if collision_info:
#		velocity = velocity.bounce(collision_info.get_normal())


func _on_timer_timeout() -> void:
	spawn_rate = randi_range(sr_min,sr_max)
	#if spawn_rate <= sr_max/5 || Global.add_scrap == true:
	#	asign_scrap_value() 
	#	var new_scrap = scrap.instantiate()
	#	new_scrap.position = pos
	#	new_scrap.get_node("Sprite2D").texture = Global.scrap_sprites[rand_scrap]
	#	add_child(new_scrap)
	#	Global.add_scrap = false
	#elif spawn_rate > sr_max/5 :
	#	var new_asteroid = asteroid.instantiate()
	#	new_asteroid.position = pos
	#	add_child(new_asteroid)
	spawn_rate = randi_range(sr_min,sr_max)
	
	rand_skip = randi_range(0 , 4)
	spawn_object()
	$Timer.start(timer)



func asign_spawner():
	pass
#	var spawner1 =  false
#	var spawner3 =  true
#	var spawner4 =  true
#	var spawner5 =  true
#	spawn_object()
#	if spawner1 == true:
#		spawner_pos = 
#		spawn_object()
#	elif spawner2 == true:
#		spawner_pos = 
#		spawn_object()
#	elif spawner3 == true:
#		spawner_pos = 
#		spawn_object()
#	elif spawner4 == true:
#		spawner_pos = 
#		spawn_object()
#	elif spawner5 == true:
#		spawner_pos = 
#		spawn_object()


func spawn_object():
	for i in range(spawner_pos.size()):
		if i == rand_skip:
			asign_scrap_value() 	
			var new_scrap = scrap.instantiate()
			new_scrap.position = spawner_pos[i]
			new_scrap.get_node("Sprite2D").texture = Global.scrap_sprites[rand_scrap]
			add_child(new_scrap)
			Global.add_scrap = false
			continue
		else:
			var new_asteroid = asteroid.instantiate()
			new_asteroid.position = spawner_pos[i]
			add_child(new_asteroid)

func spawning_rate():
	pass



func asign_scrap_value():
	rand_scrap = randi_range(0,7)
	if rand_scrap == 0 :
		Global.rand_val = randi_range(1,5)
	elif rand_scrap == 1:
		Global.rand_val = randi_range(5,10)
	elif rand_scrap == 2:
		Global.rand_val = randi_range(7,15)
	elif rand_scrap == 3:
		Global.rand_val = randi_range(9,17)
	elif rand_scrap == 4:
		Global.rand_val = randi_range(10,20)
	elif rand_scrap == 5:
		Global.rand_val = randi_range(25,30)
	elif rand_scrap == 6:
		Global.rand_val = randi_range(30,50)
	elif rand_scrap == 7:
		Global.rand_val = randi_range(50,90)
