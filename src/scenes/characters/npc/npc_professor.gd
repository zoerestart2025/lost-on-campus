extends NPC

func _ready() -> void:
	$AnimatedSprite2D.play("npc_front")
	check_item_enabled = false

func _interact() -> void:
	var start_node: String = "start"

	if GameState.flags.get("professor_gave_key", false):
		start_node = "already_gave_key"

	MessageWindow.start_dialogue(dialogue, start_node)

var dialogue = {
	"meta": {
		"name": "Professor"
	},
	"start": {
		"text": "You must be new here. Are you enjoying campus so far?",
		"choices": [],
		"next": "line2"
	},
	"line2": {
		"text": "I know how to get you back to reality.",
		"choices": [],
		"next": "may_surprised"
	},
	"may_surprised": {
		"text": "Wait — how did you know about that?!",
		"choices": [],
		"next": "professor_reveal"
	},
	"professor_reveal": {
		"text": "Because I was the one who brought you here. I was programmed by a real THAB professor to help prospective students learn about the university.",
		"choices": [],
		"next": "professor_explains"
	},
	"professor_explains": {
		"text": "To go back, you must complete every quest in this virtual campus. Only then will you return to the real world.",
		"choices": [],
		"next": "give_key"
	},
	"give_key": {
		"text": "Here is the key to the next building. Good luck, May.",
		"choices": [],
		"set_flag": "professor_gave_key"
	},
	"already_gave_key": {
		"text": "You have everything you need. Now go — the next building awaits.",
		"choices": []
	}
}
