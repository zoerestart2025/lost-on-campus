extends NPC


func _ready() -> void:
	$AnimatedSprite2D.play("npc_front")
	check_item_enabled = true
	required_item_id = "campus_card"


func _interact() -> void:
	var start_node: String = "start"
	
	if GameState.flags.get("collected_Bazooka", false):
		start_node = "freakout"
	elif _has_required_item():
		start_node = "has item"

	ConversationWindow.start_dialogue(dialogue, start_node)


var dialogue = {
	"meta": {
		"name": "Professor Doofenschmirtz"
	},
	
	"start": {
		"se": "greeting1",
		"text": "Are you looking for your campus card?",
		"choices": [],
		"next": "line2"
	},
	
	"line2": {
		"text": "You might have accidentally dropped it by the guard.",
		"choices": [],
	},

	"has item": {
		"text": "Enjoy your campus life!",
		"choices": [],
	},
	
	"freakout": {
		"text": "WHAT IN THE WORLD? A BAZOOKA? IN GERMANY?",
		"choices": [],
	},
}
