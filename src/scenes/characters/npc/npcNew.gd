extends NPC


func _ready() -> void:
	$AnimatedSprite2D.play("npc_left")


func _interact() -> void:
	var start_node: String = "start"

	if GameState.flags.get("hate2", false):
		start_node = "end"

	MessageWindow.start_dialogue(dialogue, start_node)


var dialogue = {
	"meta": {
		"name": "Michael"
	},
	
	"start": {
		"text": "Hi, I'm Michael",
		"choices": [
			{"text": "I hate you Michael", "next": "hate", "set_flag": "May hates Michael"},
			{"text": "Nice to meet you, Michael", "next": "greeting"},	
		],
	},
	
	"hate": {
		"text": "I don't care. Jesus loves us all. That's enough for me.",
		"set_flag": "hate2",
		"choices": [],
	},
	
	"greeting": {
		"text": "Nice to meet you too, babe. <3",
		"choices": [],
	},
	
	"end": {
		"text": "I still think Jesus loves you.",
		"choices": [],
	},
}
