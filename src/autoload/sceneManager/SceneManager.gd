extends CanvasLayer

@onready var animation_player = $AnimationPlayer

# Preloaded player scene used to spawn or carry the player between scenes
var player_scene = preload("uid://cm5ysdemdu1r")

# Fallback position if no spawn marker is found in the new scene
@export var fallback_position: Vector2 = Vector2(300, 650)


func _ready():
	# Start listening for scene transition requests from anywhere in the game
	EventBus.transition_requested.connect(_on_transition_requested)
	
	# Don't spawn a player on the opening screen
	if get_tree().current_scene.is_in_group("opening"):
		return
	
	# Wait one frame to ensure all nodes are fully initialized
	await get_tree().process_frame
	
	# Check if a player already exists in the starting scene
	var current_player = get_tree().current_scene.find_child("Player", true, false)
	
	if current_player == null:
		# No player found so this is likely the first scene so spawn one bruh
		var first_player = player_scene.instantiate()
		_reposition_player(first_player)


func _on_transition_requested(target_path: String, marker_name: String):
	# Save the spawn marker name before transitioning
	# so _reposition_player knows where to place the player in the new scene
	GameState.target_marker_name = marker_name
	change_scene(target_path)


func change_scene(target_path: String):
	# Find the player in the current scene before we leave it
	var player = get_tree().current_scene.find_child("Player", true, false)
	
	# What is next_scene and is_opening?
	# We can't check if a scene is in a group until it's actually instantiated,
	# so we load it temporarily just to check, then delete it immediately.
	# It never actually appears in the game, it's just there for the if condition below.
	var next_scene = load(target_path).instantiate()
	var is_opening = next_scene.is_in_group("opening")
	next_scene.free()
	
	# Dont load the player if next scene is in the opening group
	if is_opening:
		get_tree().change_scene_to_file(target_path)
		return
	
	# For intros
	if player == null:
		player = player_scene.instantiate()
	
	# Freeze the player during transition to prevent movement or input glitches
	player.velocity = Vector2.ZERO
	player.process_mode = Node.PROCESS_MODE_DISABLED
	
	# Fade to black only if animation player exists
	# It would be weird though if animation player ain't here
	if animation_player != null:
		animation_player.play("fade_to_black")
		await animation_player.animation_finished
	
	# Detach the player from the current scene before it gets deleted
	# This rescues the player node so it can be placed in the new scene
	var parent = player.get_parent()
	if parent != null:
		parent.remove_child(player)
	
	# Load the new scene
	get_tree().change_scene_to_file(target_path)
	
	# Wait two frames to ensure the new scene is fully initialized
	await get_tree().process_frame
	await get_tree().process_frame
	
	# Place the player in the new scene at the correct spawn point
	_reposition_player(player)
	
	# Fade back in only if animation player exists
	# But why wouldn't it exist, right?
	if animation_player != null:
		animation_player.play("fade_from_black")
		await animation_player.animation_finished
	
	# Re-enable the player now that the transition is complete
	var new_player = get_tree().current_scene.find_child("Player", true, false)
	if new_player:
		new_player.process_mode = Node.PROCESS_MODE_INHERIT
	
	# This will send a signal for the SoundManager to pick up and change music depending on scene
	EventBus.transition_finished.emit()


func _reposition_player(player):
	# Add the player to the new scene if they are not already in it
	if player.get_parent() == null:
		get_tree().current_scene.add_child(player)
	
	if player == null:
		print("Error: player is null for some eldritch reason")
		return
	
	# Find the designated spawn marker in the new scene
	if GameState.target_marker_name != "":
		var current_scene = get_tree().current_scene
		var marker = current_scene.find_child(GameState.target_marker_name, true, false)
		
		if marker:
			# Place player at the marker position
			player.global_position = marker.global_position
			
			# Restore the direction the player was facing before the transition
			player.player_direction = GameState.player_direction
			
			# Update the idle animation to match the restored direction
			if player.has_method("update_idle_animation"):
				player.update_idle_animation(GameState.player_direction)
		else:
			print("Error: Marker '", GameState.target_marker_name, "' not found in scene")
	else:
		# No marker specified so we just place player at fallback position
		player.global_position = fallback_position
		print("Error: Marker is not specified. Player has been placed in fallback_position.")
	
	# Reset the marker name to avoid accidentally reusing it next transition
	GameState.target_marker_name = ""
