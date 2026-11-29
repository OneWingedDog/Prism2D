extends CharacterBody2D
# w lurks

@onready var jumpTimer: Timer = $Timer

@onready var speed = 1200
var airborne: bool = false
var can_jump: bool = false
var has_collision: bool = true #only false when the embaressed animation is playing
var can_move: bool = true
var dir: int = 3
var arcPeak = 80.0
var jumpLength = 0.4

var player: CharacterBody2D


func _jump(playerLocation = CharacterBody2D):
	var currentPosition = global_position
	
