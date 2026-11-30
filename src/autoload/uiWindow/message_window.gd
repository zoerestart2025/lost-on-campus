extends CanvasLayer

@onready var label: Label = %Label

func _ready() -> void:
	EventBus.item_picked_up.connect(_on_item_picked_up)
	#EventBus.give_pamphlet.connect(_on_item_picked_up) 
	hide()


func _on_item_picked_up(item_data: Dictionary):
	print("connected to _on_item_picked_up in message_window")
	
	var item_name = item_data.get("name", "unknown")
	# checks if a conversatioin is occuring.
	#var whenConversation: bool = false
	
	# if so, interrupts conversatioin for a while.
	#if ConversationWindow.visible:
		#whenConversation = true
		#ConversationWindow.close_message()
	
	# First check if item received is a pamphlet given by the NPC
	if item_data.get("is_pamphlet", false):
		GameState.is_busy = true # blocks NPC interaction (placed here to prevent npc dialogue while receiving pamphlet)
		label.text = item_name + " received!"
		
		# After 1.5 sec, the window is gone.
		show()
		#await get_tree().create_timer(1.5).timeout 
		#hide()
		

		

		return
	# For the rest of the items that can be picked up in-game
	else:
		label.text = item_name + " collected!"
	
	# After 1.5 sec, the window is gone.
	show()
	#await get_tree().create_timer(1.5).timeout 
	#hide()
	
	# if the player gets an item during conversation, the conversation resumes again after displaying the item.
	#if whenConversation:
		#ConversationWindow.show()


func show_message(text: String):
	label.text = text
	show()



func close_message():
	hide()

func _input(event: InputEvent) -> void: 
	# Prevent from closing message_window during the ticket machine is working.
	if GameState.ticket_machine_working:
		print("ticket_machine_working is true")
		return
	
	if GameState.entrance_using_message_window:
		print("entrance_using_message_window is true")
		return
	
	if !visible:
		return
	
	if event.is_action_pressed("interact"):
		print("_input called in message_window.gd")
		close_message()
