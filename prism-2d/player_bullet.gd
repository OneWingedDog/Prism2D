extends Node2D


@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var collision: Area2D = $collision
var speed: float = 1200

func _physics_process(delta: float) -> void:
	position += transform.x * speed * delta

func _on_collision_body_entered(body: Node2D) -> void:
	if body.is_in_group("CanTakeDamage"):
		body.enemy_take_damage(15)
		animated_sprite_2d.play("Disentagrate")
		await animated_sprite_2d.animation_finished
		queue_free()
	else:
		return
