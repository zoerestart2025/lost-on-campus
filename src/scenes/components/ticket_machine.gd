extends Node2D

@export var old_card_id: String
@export var new_card_id: String
@export var new_card_name: String
@export var new_card_description: String
@export var new_card_icon: String
@export var new_card_sfx: String

var is_player_nearby: bool = false
var is_processing: bool = false  # This prevents double triggers


func _on_area_2d_body_entered(body: Node2D) -> void:
	# Only react if player enters interaction zone
	if body is Player:
		#is_player_nearby = true
		GameState.ticket_machine_working = true


func _on_area_2d_body_exited(body: Node2D) -> void:
	if body is Player:
		#is_player_nearby = false
		GameState.ticket_machine_working = false
		


func _unhandled_input(event: InputEvent) -> void:
	# Only react to interact button
	if not event.is_action_pressed("interact"):
		return
	#if not is_player_nearby:
		#return
	if not GameState.ticket_machine_working:
		return
	#get_viewport().set_input_as_handled()
	#await get_tree().process_frame
	if not InventoryManager.has_item_id(old_card_id):
		print("Player does not have the campus card")
		if not MessageWindow.visible:
			SoundManager.play_sfx_failure()
			MessageWindow.show_message("You don't have anything to charge here.")
			return
		else:
			print("MessagWindow is visible.")
			MessageWindow.close_message()
			return
	else:
		print("IventoryManager has the old card")
	#GameState.ticket_machine_working = true
	print("try_interact called")
	try_interact()
	#GameState.ticket_machine_working = false
	

func try_interact() -> void:
	# This will prevent overlapping interactions
	if is_processing:
		return

	#if GameState.ticket_machine_working:
		#return

	#if not is_player_nearby:
		#return

	#if MessageWindow.visible:
		#MessageWindow.close_message()
		#return
	
	if not GameState.ticket_machine_working:
		return
	

	# Check inventory BEFORE starting sequence
	if not InventoryManager.has_item_id(old_card_id):
		SoundManager.play_sfx_failure()
		MessageWindow.show_message("You don't have anything to charge here.")
		return

	# Start interaction safely
	is_processing = true
	#GameState.ticket_machine_working = true
	await update_card()
	is_processing = false
	#GameState.ticket_machine_working = false


func update_card() -> void:
	# SFX at interaction start
	SoundManager.play_sfx_ticket_machine()

	# Dialogue sequence 
	MessageWindow.show_message("Looks like you want to top up your campus card. Reading card...")
	await get_tree().create_timer(2).timeout

	MessageWindow.show_message("Updating...")
	await get_tree().create_timer(2).timeout

	MessageWindow.show_message("Almost done...")
	await get_tree().create_timer(2.5).timeout

	MessageWindow.show_message("Done!")

	# Remove old card
	InventoryManager.remove_item(old_card_id)

	# Build the new item data and add it to inventory via EventBus
	var item_data = {
		"name": new_card_name,
		"id": new_card_id,
		"description": new_card_description,
		"icon": new_card_icon,
		"sfx": new_card_sfx
	}

	# Save a flag so the game remembers the player has this new item
	GameState.flags[new_card_id] = true

	# Emit pickup event (drives UI + sound + inventory UI)
	EventBus.item_picked_up.emit(item_data)

	MessageWindow.show_message("Your " + new_card_name + " is ready!")
	
	await get_tree().create_timer(2).timeout
	
	MessageWindow.close_message()
	
	
#⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡟⣉⠟⣋⢻⣿⣿
#⣿⣿⣿⣿⣿⣿⣿⣿⡿⠿⠇⠃⠐⠀⣼⣿⣿
#⡿⠟⠛⠛⢉⣭⣥⣆⠀⢹⠁⠉⣽⣆⢿⣿⣿
#⡇⠀⠀⠀⠈⣿⣿⣿⣶⣾⣷⣶⣿⣿⢸⣿⣿
#⡇⠀⠀⠀⠀⣿⣿⣿⣿⣿⣿⣿⣿⣿⢸⣿⣿
#⣿⣦⣀⠠⠼⢿⢿⣿⡿⠛⣋⣬⣿⣿⣸⣿⣿
#⣿⣿⣿⣿⣷⡶⢈⠛⠻⠶⠚⠛⠋⣡⡜⢿⣿
#⣿⣿⣿⣿⣿⠇⢨⣿⣶⣶⣶⣾⣿⢀⡿⡌⣿
#⣿⣿⣿⣿⣿⡆⠘⠿⣿⣿⣿⣿⠿⢠⣴⡇⣽
#⣿⣿⣿⣿⣿⣿⡄⣦⠀⠀⠀⠀⣰⠌⠉⢸⣿
#⣿⣿⣿⣿⣿⣿⣷⢹⠿⢧⠸⡿⣿⣷⡇⢸⣿
#⣿⣿⣿⣿⣿⣿⣿⠈⣓⡛⡀⠓⠬⠽⠇⢸⣿
#⣿⣿⣿⣿⣿⣿⢋⣥⠉⠉⣛⠘⠛⠛⢃⢸⣿
#⣿⣿⣿⣿⣿⣿⣌⠒⠛⢈⡀⠜⠵⠄⠁⣼⣿
#⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⣶⣶⣶⣾⣿⣿
	
	
# --------------------------------------------------------------------------
# The code below is if we ever need to have a general purpose ticket machine
# --------------------------------------------------------------------------
	
#extends Node2D
#
## Item exchange
#@export var old_item_id: String           # item to take from player
#@export var new_item_name: String         # new item to give
#@export var new_item_id: String           # new item id
#@export var new_item_description: String  # new item description
#@export var new_item_icon: String         # new item icon path
#
## Conditions
#@export var use_limit: int = 1            # how many times can this machine be used, 0 = unlimited
#@export var required_flag: String         # optional, machine only works if this flag is true
#@export var cost: int = 0                 # optional money cost, 0 = free
#
## Messages shown to player
#@export var processing_message: String = "Processing..."
#@export var success_message: String = "Done!"
#@export var no_item_message: String = "You don't have the required item."
#@export var already_used_message: String = "This machine has already been used."
#@export var insufficient_funds_message: String = "You don't have enough money."
#@export var flag_required_message: String = "You can't use this yet."
#
#var is_player_nearby: bool = false
#var use_count: int = 0  # tracks how many times this machine has been used
#
#func _on_area_2d_body_entered(body: Node2D) -> void:
	#if body is Player:
		#is_player_nearby = true
#
#func _on_area_2d_body_exited(body: Node2D) -> void:
	#if body is Player:
		#is_player_nearby = false
		#MessageWindow.close_message()
#
#func _input(event: InputEvent) -> void:
	#if not is_player_nearby:
		#return
	#if event.is_action_pressed("interact"):
		#try_use_machine()
#
#func try_use_machine():
	## Check use limit
	#if use_limit > 0 and use_count >= use_limit:
		#MessageWindow.show_message(already_used_message)
		#return
	#
	## Check required flag
	#if required_flag != "" and not GameState.flags.get(required_flag, false):
		#MessageWindow.show_message(flag_required_message)
		#return
	#
	## Check required item
	#if old_item_id != "" and not InventoryManager.has_item_id(old_item_id):
		#MessageWindow.show_message(no_item_message)
		#return
	#
	## Check money
	#if cost > 0 and GameState.money < cost:
		#MessageWindow.show_message(insufficient_funds_message)
		#return
	#
	## All conditions met, perform the exchange
	#await do_exchange()
#
#func do_exchange():
	## Show processing message and wait
	#MessageWindow.show_message(processing_message)
	#await get_tree().create_timer(1.5).timeout
	#
	## Consume required item if set
	#if old_item_id != "":
		#InventoryManager.remove_item(old_item_id)
	#
	## Deduct money if cost is set
	#if cost > 0:
		#GameState.money -= cost
	#
	## Give new item if set
	#if new_item_id != "":
		#var item_data = {
			#"name": new_item_name,
			#"id": new_item_id,
			#"description": new_item_description,
			#"icon": new_item_icon
		#}
		#GameState.flags[new_item_id] = true
		#EventBus.item_picked_up.emit(item_data)
	#
	## Increment use count
	#use_count += 1
	#
	## Show success message
	#MessageWindow.show_message(success_message)
