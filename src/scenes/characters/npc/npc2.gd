extends NPC


func _ready() -> void:
	$AnimatedSprite2D.play("npc_front")
	check_item_enabled = true
	required_item_id = "campus_card"


func _interact() -> void:
	var start_node: String = "start"
	
	if GameState.flags.get("collected_Bazooka", false):
		start_node = "freakout"
	elif GameState.flags.get("player has entered building", false):
		start_node = "cheery encouragement"
	elif _has_required_item():
		start_node = "has item"

	ConversationWindow.start_dialogue(dialogue, start_node)


var dialogue = {
	"meta": {
		"name": "Muscle Guard #9"
	},
	
	"start": {
		"text": "Hey there! You can only enter the building if you have the egg-",
		"choices": [],
		"next": "line2"
	},
	
	"line2": {
		"se": "greeting2",
		"text": "... I mean the campus card! Sorry, been a long day, hehe.",
		"choices": []
	},

	"has item": {
		"text": "Ah, I see you have the campus card. Herzlich Willkommen to TH Aschaffenburg! :)",
		"choices": []
	},
	
	"cheery encouragement": {
		"text": "Hope you enjoy your stay in our awesome university!",
		"choices": [],
	},
	
	"freakout": {
		"text": "Nice bazooka. Too bad you are under arrest!",
		"choices": [],
	},
}
