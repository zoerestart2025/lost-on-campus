extends NodeState

@export var player: Player
@export var animated_sprite_2d: AnimatedSprite2D
@export var SPEED: int = 200

func _on_process(_delta : float) -> void:
	pass


func _on_physics_process(_delta : float) -> void:
	var direction: Vector2 = GameInputEvents.movement_input()
	if direction == Vector2.UP:
		animated_sprite_2d.play("walk_back")
	elif direction == Vector2.DOWN:
		animated_sprite_2d.play("walk_front")
	elif direction == Vector2.LEFT:
		animated_sprite_2d.play("walk_left")
	elif direction == Vector2.RIGHT:
		animated_sprite_2d.play("walk_right")
		
	if direction != Vector2.ZERO:
		GameState.player_direction = direction
		player.player_direction = direction
	
	player.velocity = direction * SPEED
	player.move_and_slide()
	
	if direction != Vector2.ZERO:
		print("Update GameState.gd and player.player_direction", direction)
	else:
		print("Current GameState.player_direction: ", GameState.player_direction)
		print("Current player.player_direction: ", player.player_direction)

func _on_next_transitions() -> void:
	if !GameInputEvents.is_movement_input():
		transition.emit("Idle")


func _on_enter() -> void:
	pass


func _on_exit() -> void:
	animated_sprite_2d.stop()
