extends CharacterBody2D

@export var vert_speed = Vector2(0, 500)
const scrap = preload("res://scrap.tscn")
const asteroid = preload("res://asteroid.tscn")
var pos
var spawn_rate
var rand_timer
var sr_min = 0
var sr_max = 10
var rt_min = 1
var rt_max = 2

func _ready() -> void:
	rand_timer = randf_range(rt_min,rt_max)
	$Timer.start(rand_timer)
	velocity = vert_speed


func _physics_process(delta: float) -> void:
	pos = $Marker2D.global_position
	var collision_info = move_and_collide(velocity * delta)
	if collision_info:
		velocity = velocity.bounce(collision_info.get_normal())


#func asign_scrap_value():
	

func _on_timer_timeout() -> void:
	spawn_rate = randi_range(sr_min,sr_max)
	if spawn_rate <= sr_max/5 || Global.add_scrap == true: 
		var new_scrap = scrap.instantiate()
		new_scrap.position = pos
		add_child(new_scrap)
		Global.add_scrap = false
	elif spawn_rate > sr_max/5 :
		var new_asteroid = asteroid.instantiate()
		new_asteroid.position = pos
		add_child(new_asteroid)
	spawn_rate = randi_range(sr_min,sr_max)
	rand_timer = randf_range(rt_min,rt_max)
	$Timer.start(rand_timer)
