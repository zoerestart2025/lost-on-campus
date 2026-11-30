extends NPC

func _ready() -> void:
	$AnimatedSprite2D.play("npc_right")
	check_item_enabled = false

func _interact() -> void:
	ConversationWindow.start_dialogue(dialogue, "start")

var dialogue = {
	"meta": {
		"name": "Helpful Harriet"
	},
	"start": {
		"text": "Hello! Do you need any help?",
		"choices": [
			{"text": "Looking for the student dorms actually", "next": "dorms"},
			{"text": "Just walking around", "next": "sightseeing"},
		],
		"sfx": "67",
	},
	"dorms": {
		"text": "The dorms! Just keep going all the way west of this campus.",
		"choices": [],
		"next": "dorms2"
	},
	"dorms2": {
		"text": "It's a plain white, boxy looking building.",
		"choices": [
			{"text": "I see. Thank you!", "next": "dorms3"},
		],
	},
	"dorms3": {
		"text": "You're welcome!",
		"choices": [],
		"next": ""
	},
	"sightseeing": {
		"text": "Oh, very nice. Try checking out the lawns. You might get lucky!",
		"choices": [],
		"next": "sightseeing2"
	},
	"sightseeing2": {
		"text": "Anyway, let me know if you need anything.",
		"choices": [],
		"next": ""
	},
}
