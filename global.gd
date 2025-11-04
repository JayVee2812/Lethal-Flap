extends Node


var health = 100
var min_hp = 0

var speed = -7
var lives = 3
var level = 1

var wave_counter = 0

var goal = false
var quota_reached = false
var flag_pole = false

var scrap: int = 0
var add_scrap: bool = false
var rand_val

var wall_startpoint = -450

var game_over = false

var spawn_rate = 2.5
var scrap_points = 10

var easy = false
var hard = false
var took_dmg = false
var asteriod_damage = 20
var laser_damage
var select_difficulty = true

var dying = false

var wall_move = 0.5
var wall_speed = 50
var isDead = false
var died = false
var w_move_hold = 0.5
var stopped = false

var base_quota = 130
var quota_increment = 50
var quota_multiplier = 1.25
var quota: int = base_quota

var scraps = ["hammer", "wrench", "screw", "gear", "spring", "tire", "battery", "chip" ]
var rand_scrap 

var bank = 0

var b_hold
var s_hold
var q_hold
var waves = 10
var rare_item = 8

var scrap_sprites = [
preload("res://Sprites/NEW/Scraps/item54.png"), 
preload("res://Sprites/NEW/Scraps/item443.png"),
preload("res://Sprites/NEW/Scraps/item446.png"), 
preload("res://Sprites/NEW/Scraps/item448.png"),
preload("res://Sprites/NEW/Scraps/item449.png"),
preload("res://Sprites/NEW/Scraps/item450.png"),
preload("res://Sprites/NEW/Scraps/item451.png"),
preload("res://Sprites/NEW/Scraps/item464.png")
]

func _process(delta: float) -> void:
	if lives < 0:
		isDead = true
