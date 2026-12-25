extends CharacterBody2D


@onready var player: Node2D = get_tree().get_first_node_in_group("Player")
var speed: float = 600.0
var direction: Vector2
@onready var hurt_zone: Area2D = $HurtZone
@onready var damage_delay: Timer = $"Damage delay"
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

func _physics_process(delta: float) -> void:
	if player:
		direction = global_position.direction_to(player.global_position)
		velocity = direction * speed
		velocity.y -= player.global_position.y + 570
	else:
		return
	if damage_delay.is_stopped() == false:
		animated_sprite_2d.rotation = (randf_range(0, 360))
	else:
				animated_sprite_2d.rotation = 0
	var onPlayer = hurt_zone.get_overlapping_bodies()
	if onPlayer and damage_delay.is_stopped():
		damage_delay.start()
		player.take_damage(5)
	move_and_slide()

#func _on_hurt_zone_body_entered(body: Node2D) -> void:
	#if body.is_in_group("Player"):
		#player.take_damage(5)
		#damage_delay.start()
