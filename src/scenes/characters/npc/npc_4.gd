extends NPC

func _ready() -> void:
	$AnimatedSprite2D.play("npc_front")
	check_item_enabled = true
	required_item_id = "campus_card_50"

func _interact() -> void:
	
	var start_node: String = "start"
	
	if GameState.flags.get("she is rude", false):
		start_node = "she talked again"
	elif GameState.flags.get(required_item_id, false):
		start_node = "has item"
	elif GameState.flags.get("player has entered building1", false):
		start_node = "not yet charged card"
	elif GameState.flags.get("campus_card_0", false):
		start_node = "not yet entered building1"
	elif GameState.flags.get("she does not need help", false):
		start_node = "she does not need help"
	
	print("Selected start_node: ", start_node)
	ConversationWindow.start_dialogue(dialogue, start_node)

var dialogue = {
	"meta": {
		"name": "Professor"
	},
	
	"start": {
		"text": "May I help you?",
		"choices": [
			{"text": "Yes", "next": "what are you looking for?", "set_flag": "she accepted my help"},
			{"text": "No", "next": "she refused my kindness", "set_flag": "she does not need help"},
			{"text": "Hell No", "next": "he is upset", "set_flag": "she is rude"}
		]
	},
	
	"what are you looking for?": {
		"text": "What are you looking for?",
		"choices": [
			{"text": "I am looking for my Campus Card", "next": "tell the place"},
			{"text": "Actually, I dont need your help", "next": "she refused my kindness", "set_flag": "she does not need help"}
		]
	},
	
	"she refused my kindness": {
		"text": "Okay take care",
		"choices": []
	},
	
	"he is upset": {
		"se": "surprised",
		"text": "What is wrong with you! Never talk to me again!",
		"choices": [],
		"set_flag": "she is rude",
	},
	
	"tell the place": {
		"text": "I saw it at the ground",
		"choices": [
			{"text": "Thank you so much", "next": "thank you"},
			{"text": "I cant trust you", "next": "she is rude", "set_flag": "she is rude"}
		]
	},
	
	"has item": {
		"text": "You charged 50 euros in the card? What a rich boy are you?",
		"choices": []
	},
	
	"not yet entered building1": {
		"text": "Oh, you havent entered building1?",
		"choices": []
	},
	
	"not yet charged card": {
		"text": "You can charge your card at building1",
		"choices": []
	},
	
	"she talked again": {
		"text": "...",
		"choices": []
	},
	
	"thank you": {
		"text": "No worries",
		"choices": []
	},
	
	"she does not need help": {
		"text": "Didnt you say you didnt need help right?",
		"choices": [
			{"text": "Actually, I need your help", "next": "start"},
			{"text": "I dont need your help", "next": "he is upset", "set_flag": "she is rude"}
		]
	}
}
