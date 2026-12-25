extends Node2D
@onready var muzzle: Node2D = $Muzzle
@onready var gun: Node2D = $"."

@export var BulletType = PackedScene.new()

func _process(delta: float) -> void:
	look_at(get_global_mouse_position())
	if Input.is_action_just_pressed("leftClick"):
		shoot()


func shoot():
	var FiredBullet = BulletType.instantiate()
	#muzzle.add_friend(FiredBullet)
	muzzle.get_tree().current_scene.add_child(FiredBullet)
	FiredBullet.global_position = muzzle.global_position
	FiredBullet.global_rotation = muzzle.global_rotation
	
	if rotation_degrees > 90 and rotation_degrees < 270:
		scale.y = -1
	else:
		scale.y = 1
