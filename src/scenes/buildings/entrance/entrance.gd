extends Node2D

# Set these in the Inspector for each entrance in your game
@export_file("*.tscn") var target_scene_path: String   # which scene to go to
@export var spawn_point_name: String                   # where player spawns in next scene
@export var required_item_name: String                 # displayed to player in the in-game Message Window
@export var required_item_id: String                   # used for script logic, must match collectable_id
@export var entered_flag: String                       # flag to set when player enters e.g. "player has entered building 1"

var is_player_nearby: bool = false
var is_item_needed: bool = false

func _on_body_entered(body: Node2D) -> void:
	# Ignore anything that isn't the player
	print(body.name)
	if not body.name == "Player":
		return
	
	print("Player entered")
	
	GameState.entrance_using_message_window = true
	
	is_player_nearby = true
	
	# If player needs an item for this entrance and 
	# doesn't have the required item, stop here
	# The _input function below handles showing the message
	#if required_item_id != "" and not InventoryManager.has_item_id(required_item_id):
	if required_item_id != "" and not GameState.flags.get(required_item_id, false):
		print("you dont have the required item. ")
		return
	
	# Safety check to make sure a scene was assigned in the Inspector
	if target_scene_path == "":
		print("Error: No assigned target_scene_path")
		return
	
	# Save a flag so NPCs know the player has entered
	# Only saves if entered_flag was set in the Inspector
	if entered_flag != "":
		GameState.flags[entered_flag] = true
	
	# Save spawn point and player direction to GameState so they
	# survive the scene transition and the player appears in the right place
	GameState.target_marker_name = spawn_point_name
	GameState.player_direction = body.player_direction
	
	# tell the EventBus to trigger the scene transition
	# SceneManager.gd listens to this signal and performs the actual transition
	EventBus.transition_requested.emit(target_scene_path, spawn_point_name)

func _on_body_exited(body: Node2D) -> void:
	if body is Player:
		print("Player exited")
		is_player_nearby = false
		# Close any message that was shown while player was nearby
		MessageWindow.close_message()
		GameState.entrance_using_message_window = false

func _unhandled_input(event: InputEvent) -> void:
	# Only handle input when player is nearby
	if not is_player_nearby:
		return
	
	# Only show item message if this entrance requires an item
	if required_item_id != "" and event.is_action_pressed("interact"):
		print("interact with entrance.")
		# Only show the message if the player is missing the required item
		# If they have it, _on_body_entered already triggered the transition 
		if not InventoryManager.has_item_id(required_item_id):
			print("InventoryManager has the required item.")
			# toggle the message window on and off with each press
			if not MessageWindow.visible:
				print("MessageWindow is supposed to pop up.")
				SoundManager.play_sfx_locked_door()
				MessageWindow.show_message("You need a " + required_item_name + " to enter.")
				# Not allow users to use close() in message_window.gd
				get_viewport().set_input_as_handled()
				print(MessageWindow.visible)
			else:
				print("entrance.gd is gonna use close_message()")
				MessageWindow.close_message()
				return
		else:
			print("Player does have the required item.")
