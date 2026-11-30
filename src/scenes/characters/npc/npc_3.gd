extends NPC


func _ready() -> void:
	$AnimatedSprite2D.play("npc_left")
	check_item_enabled = true
	required_item_id = "Bazooka"
	EventBus.call_function_in_conversation.connect(_on_conversation_event)


func _interact() -> void:
	var start_node: String = "start"
	
	if _has_required_item():
		start_node = "has item"
		InventoryManager.remove_item(required_item_id)
	elif GameState.flags.get("bob receives bazooka", false):
		start_node = "after bazooka"
	elif GameState.flags.get("player helps", false):
		start_node = "after accept"
	elif GameState.flags.get("player declines", false):
		start_node = "decline with choice"
			
	ConversationWindow.start_dialogue(dialogue, start_node)


func _on_conversation_event(event_name: String):
	if event_name == "give_pamphlet_campus_card":
		
		# This condition ensures pamphlet is only given once
		if not GameState.flags.get("pamphlet_campus_card_given", false):
			GameState.flags["pamphlet_campus_card_given"] = true
			EventBus.give_pamphlet.emit(campus_card_pamphlet)
			
			# This signal is for soundManager to pick up
			EventBus.item_picked_up.emit(campus_card_pamphlet) 


var campus_card_pamphlet = {
	"name": "Campus Card Pamphlet",
	"id": "Pamphlet 1",
	"description": "Info about the campus card. Spacebar to read more!",
	"icon": "res://assets/game/Objects/pamphlet.png",
	"is_pamphlet": true,
	"pamphlet_title": "Campus Card Info",
	"pamphlet_content": "A campus card is used for many things. You can use it to buy stuff. You can use it to identify yourself to the police. And if you are skilled enough, you can even use it as a shuriken with the right flick of the wrist! Such is the wondrous nature of the university campus card, that even dark, miserable shapes from eldritch shadows covet this powerful tool. So be careful friend, and do not lose your unibversity campus card. Or else!",
	"pamphlet_image": "res://assets/game/campus card pamphlet.jpg",
	"sfx" : "epic"
}


var dialogue = {
	"meta": {
		"name": "Bob"
	},
	
	"start": {
		"text": "Can you help me?",
		"choices": [
			{"text": "Yes", "next": "accept", "set_flag": "player helps"},
			{"text": "No", "next": "decline", "set_flag": "player declines"},
			{"text": "Hell Naw!", "next": "decline hard", "set_flag": "player declines"},
			{"text": "Talk to the hand, buddy", "next": "decline hard", "set_flag": "player declines"},
			{"text": "Nope", "next": "decline with choice", "set_flag": "player declines"},
		]
	},

	"accept": {
		"text": "Great! Bring me a bazooka please.",
		"choices": []
	},

	"decline": {
		"text": "Maybe next time.",
		"choices": []
	},
	
	"decline hard": {
		"text": "How rude!",
		"choices": []
	},
	
	"decline with choice": {
		"text": "Are you sure you don't really want to help?",
		"choices": [
			{"text": "Yes, I am very sure.", "next": "very well"},
			{"text": "Fine, I'll help.", "next": "accept", "set_flag": "player helps"},	
		]
	},
	
	"very well": {
		"sfx": "huh",
		"text": "Shame on you!",
		"choices": []
	},
	
	"after accept": {
		"text": "Did you find the bazooka yet?",
		"choices": []
	},

	"has item": {
		"text": "WHOA! I didn't actually expect you to find a bazooka. Thanks!",
		"set_flag": "bob receives bazooka",
		"choices": [],
		"next": "pamphlet giving"
	},
	
	"pamphlet giving": {
		"text": "You know what, let me give you a lil' something for your trouble...",
		"event": "give_pamphlet_campus_card",
		"choices": [],
	},
	
	"after bazooka": {
		"text": "I gotta meet my granny later tonight...",
		"choices": []
	}
}
