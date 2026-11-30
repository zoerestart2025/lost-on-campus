extends NPC

func _ready() -> void:
	$AnimatedSprite2D.play("npc_front")
	check_item_enabled = false

func _interact() -> void:
	ConversationWindow.start_dialogue(dialogue, "start")

var dialogue = {
	"meta": {
		"name": "Helpful Harry"
	},
	"start": {
		"text": "Hey there. You need directions or something?",
		"choices": [
			{"text": "I'm looking for the student dorms?", "next": "dorms"},
			{"text": "Sorry, just looking around", "next": "sightseeing"},
		],
		"sfx": "sup",
	},
	"dorms": {
		"text": "Head northwest from here.",
		"choices": [],
		"next": "dorms2"
	},
	"dorms2": {
		"text": "It's a big white building, flat concrete roof.",
		"choices": [
			{"text": "Thanks a lot", "next": "dorms3"},
		],
	},
	"dorms3": {
		"text": "No problem. Good luck.",
		"choices": [],
		"next": ""
	},
	"sightseeing": {
		"text": "Fair enough. The lawns are nice if you have time.",
		"choices": [],
		"next": ""
	},
}
