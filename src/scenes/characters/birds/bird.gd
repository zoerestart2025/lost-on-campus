extends Node2D

var direction: Vector2
var speed: float

func setup(type: Dictionary):
	direction = type["direction"].normalized()
	speed = type["speed"]
	$AnimatedSprite2D.play(type["animation"])

func _process(delta):
	position += direction * speed * delta
	var camera = get_tree().current_scene.find_child("Camera2D", true, false)
	var cam_pos = camera.global_position if camera else Vector2.ZERO
	var screen = get_viewport_rect().size
	
	# Delete if off screen in any direction
	# We add 100 as a buffer to make sure DA BIRD disappears off screen
	if position.x > cam_pos.x + screen.x + 100:
		queue_free()
	elif position.x < cam_pos.x - screen.x - 100:
		queue_free()
	elif position.y > cam_pos.y + screen.y + 100:
		queue_free()
	elif position.y < cam_pos.y - screen.y - 100:
		queue_free()
