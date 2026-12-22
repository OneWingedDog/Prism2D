extends Node2D

var speed = 900.0
var direction =  Vector2(0,0)
@onready var Player: CharacterBody2D = get_tree().get_first_node_in_group("Player")
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var kill_timer: Timer = $KillTimer


func _physics_process(delta: float) -> void:
	position += transform.x * speed * delta



func _on_collision_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		speed = 0
		Player.take_damage(10)
		animated_sprite_2d.play("Disentagrate")
		await animated_sprite_2d.animation_finished
		queue_free()


func _on_kill_timer_timeout() -> void:
	animated_sprite_2d.play("Disentagrate")
	await animated_sprite_2d.animation_finished
	queue_free()
