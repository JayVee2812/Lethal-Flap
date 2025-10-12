extends Node

var speed = -7

var goal = false
var quota_reached = false
var flag_pole = false

var scrap: int = 0
var add_scrap: bool = false
var rand_val

var wall_startpoint = -1390


var wall_move = 0.5
var wall_speed = 5
var isDead = false
var died = false
var wall_pos

var base_quota = 130
var quota_increment = 50
var quota_multiplier = 1.25
var quota: int = base_quota

var scraps = ["hammer", "wrench", "screw", "gear", "spring", "tire", "battery", "chip" ]
var rand_scrap 

var bank = 0
var s_hold
var q_hold
var waves = 16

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
