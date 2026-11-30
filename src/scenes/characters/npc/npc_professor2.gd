extends NPC

func _ready() -> void:
	$AnimatedSprite2D.play("npc_front")
	check_item_enabled = false

func _interact() -> void:
	var start_node: String = "start"

	if GameState.flags.get("game_complete", false):
		start_node = "farewell"

	MessageWindow.start_dialogue(dialogue, start_node)

var dialogue = {
	"meta": {
		"name": "Professor"
	},
	"start": {
		"text": "May! You made it. You've completed every quest.",
		"choices": [],
		"next": "may_asks"
	},
	"may_asks": {
		"text": "What are you doing here?",
		"choices": [],
		"next": "professor_explains"
	},
	"professor_explains": {
		"text": "I'm here to take you back home. You've done everything you needed to do.",
		"choices": [],
		"next": "may_hesitates"
	},
	"may_hesitates": {
		"text": "Actually... I'm not sure I want to go. I've really enjoyed being here and talking to everyone.",
		"choices": [],
		"next": "professor_wisdom"
	},
	"professor_wisdom": {
		"text": "Why experience it virtually when you can do all of this in real life?",
		"choices": [],
		"next": "may_agrees"
	},
	"may_agrees": {
		"text": "You're absolutely right. Okay. I'm ready.",
		"choices": [],
		"next": "portal_open"
	},
	"portal_open": {
		"text": "Then it's time. Good luck out there, May. Goodbye.",
		"choices": [],
		"set_flag": "game_complete"
	},
	"farewell": {
		"text": "Go on now. Your real adventure is just beginning.",
		"choices": []
	}
}
