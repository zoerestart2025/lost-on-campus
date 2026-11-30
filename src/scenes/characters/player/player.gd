class_name Player
extends CharacterBody2D

# For the sound effect function
var is_left_foot: bool = false

func _ready() -> void:
	# Listen for the game_started signal from the Opening screen via EventBus
	# When received, _on_game_started() will be called automatically
	EventBus.game_started.connect(_on_game_started)
	
	# Disable the camera by default so it doesn't activate on the Opening screen
	%Camera2D.enabled = false
	
	# This is for debugging shortcut. if we start the game directly 
	# from the editor, manually call _on_game_started()
	# so the camera turns on and the game works normally
	# DELETE ONCE GAME IS COMPLETE!
	if not get_tree().current_scene.is_in_group("opening"):
		_on_game_started()

func _on_game_started():
	# Turn the camera on when the game officially starts
	%Camera2D.enabled = true

# player_direction uses a custom getter and setter to stay in sync with GameState
# This means reading or writing player_direction anywhere automatically
# reads and writes to GameState.player_direction instead
# So the direction is always consistent across scenes
var player_direction: Vector2:
	get:
		# Always read direction from GameState so it survives scene transitions
		return GameState.player_direction
	set(value):
		# Only save direction if it's not zero (zero means the player is idle)
		# This ensures the last real movement direction is always preserved
		if value != Vector2.ZERO:
			GameState.player_direction = value

# ###########################################################################################
# In shoichi's code, this was deleted, and node state machine was updated. Need to ask why
# ########################################################################################### 
#func update_idle_animation(direction: Vector2):
	# # When the player transitions to a new scene, this ensures their idle animation
	# # matches the direction they were facing rather than snapping to a default direction
	#var idle_state = $StateMachine/Idle
	#if idle_state:
		#idle_state.update_idle_animation(direction)
# ###########################################################################################		
		
# When the player transitions to a new scene, this ensures their idle/walk animation
# matches the direction they were facing rather than snapping to a default direction
func update_animation(state_prefix: String):
	var direction_name = "front"
	if player_direction. x > 0: direction_name = "right"
	elif player_direction. x < 0: direction_name = "left"
	elif player_direction. y > 0: direction_name = "front"
	elif player_direction. y < 0: direction_name = "back"
	
	var animation_name = state_prefix + "_" + direction_name
	
	# Only tell the sprite to play a new animation when the 
	# desired animation is different from the one already playing.
	# This prevents animation to keep restarting to frame 0
	if %AnimatedSprite2D.animation != animation_name: 
		%AnimatedSprite2D.play(animation_name)


# This checks if player sprite is walking
# Used for playing sound effects while walking
func _on_animated_sprite_2d_frame_changed() -> void:
	if velocity.length() <= 0: # If velocity is 0.
		return
	
	if %AnimatedSprite2D.animation.begins_with("walk"):
		# Modulo 2 ensures that the sfx only plays every other frame 
		if %AnimatedSprite2D.frame % 2 == 0: 
			_play_alternating_foot_step()

# Play two sfx alternately to make it more natural
func _play_alternating_foot_step():
	if is_left_foot == true:
		SoundManager.play_sfx_walking_on_grass_1()
	else:
		SoundManager.play_sfx_walking_on_grass_2()
	
	# Saving the opposite value so each time the function gets called, 
	# the if else condition above is run alternately 
	is_left_foot = !is_left_foot
