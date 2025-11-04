extends RigidBody2D

var jump_force = 500
var healthy = Global.health
@onready var hit_player = $HitAnimationPlayer

func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		apply_central_impulse(Vector2(0,-jump_force))
	health()
	dying()


func health():
	if Global.health <= 0:
		Global.health = Global.min_hp
		Global.lives = Global.lives - 1
		Global.died = true
		queue_free()


func _on_hurtbox_area_entered(area: Area2D) -> void:
	if area.is_in_group("Dmg"):
		hit_player.play("Hit")


func dying():
	if Global.dying == true:
		hit_player.play("Hit")
		Global.dying = false
