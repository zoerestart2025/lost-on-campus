extends NPC


func _ready() -> void:
	$AnimatedSprite2D.play("npc_front")
	check_item_enabled = true
	required_item_id = "campus_card"


func _interact() -> void:
	var start_node: String = "start"
	
	if GameState.flags.get("Bazooka", false):
		start_node = "show the way"
	elif GameState.flags.get("hesitate", false):
		start_node = "talk again"
	elif GameState.flags.get("after knowing", false):
		start_node = "on after knowing"

	ConversationWindow.start_dialogue(dialogue, start_node)


var dialogue = {
	"meta": {
		"name": "Normal Michel"
	},
	
	"start": {
		"se": "greeting1",
		"text": "What are you doing here?",
		"choices": [
			{"text": "I am looking for the way to go back home", "next": "tell her the way"},
			{"text": "I just enjoy my life.", "next": "I see"}      
		],
	},
	
	"on after knowing": {
		"text": "Did you find a bazooka?"
	},
	
	"I see": {
		"text": "Enjoy your campus life!",
		"choices": [],
	},
	
	"tell her the way": {
		"text": "You will find it out when you birng a Bazooka for me",
		"set_flag": "after knowing",
		"choices": [],
	},
	
	"show the way": {
		"se": "greeting1",
		"text": "What are you doing here?",
		"choices": [
			{"text": "I am looking for the way to go back home", "next": "she already has a bazooka"},
			{"text": "I just enjoy my life.", "next": "I see"}      
		],
	},
	
	"she already has a bazooka": {
		"text": "Oh you already have a bazooka.",
		"next": "show the options"
	},
	
	"show the options": {
		"text": "You use the bazooka and you can go back home",
		"next": "show the options2"
	},
	
	"show the options2": {
		"text": "Do you really want to go back home? I guess you cannot come here again...",
		"choices": [
			{"text": "Yes, I want to go back home", "next": "good bye"},
			{"text": "I feel like there is still something that I can do in this world.", "next": "show the options3", "set_flags": "hesitate"}
		]
	},
	
	"show the options3": {
		"text": "Sure. Talk to me when you are ready."
	},
	
	"talk again": {
		"text": "Are you ready to go back home?",
		"choices": [
			{"text": "Yes, I want to go back home"},
			{"text": "I feel like there is still something that I can do in this world.", "next": "show the options3"}
		]
	},
	
	"good bye": {
		"text": "Good bye!",
		"event": "back_home"
	}
}
