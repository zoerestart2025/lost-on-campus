class_name CollectableComponent
extends Area2D

@export var collectable_name: String
@export var collectable_id: String
@export var collectable_decription: String
@export_file("*.png", "*.jpg") var collectable_icon: String = ""
@export var collectable_sfx: String

var is_player_nearby: bool = false

func _ready() -> void:
	# Prevents items already collected from respawning when player re-enters a scene 
	if collectable_id != "" and GameState.flags.get(collectable_id, false):
		queue_free()

func _on_body_entered(body: Node2D) -> void:
	print("Someone is in front of this")
	if body is Player:
		is_player_nearby = true

func _on_body_exited(body: Node2D) -> void:
	if body is Player:
		is_player_nearby = false


func _unhandled_input(event: InputEvent) -> void: # _unhandled_input is less priory than _input
	if event.is_action_pressed("collect") and is_player_nearby == true:
		collect()
		get_viewport().set_input_as_handled() # This ensures that the click is only used for "collect"
	#if event.is_action_pressed("collect") and is_player_nearby == false:
		#print("collectable_component used close_message in MessageWindow")
		#MessageWindow.close_message()

func collect():
		print("==========Item collected==========")
		var item_data = {
			"name": collectable_name, 
			"id": collectable_id, 
			"description": collectable_decription,
			"icon": collectable_icon,
			"sfx": collectable_sfx
		}
		
		GameState.flags[collectable_id] = true # Storing the flag that the player picked the itme as collactable_id.
		print("collectable_id ", collectable_id, " is stored as a flag")
		EventBus.item_picked_up.emit(item_data) # yalling like i was just taken by player to the bus
		queue_free() # for components to disappear
