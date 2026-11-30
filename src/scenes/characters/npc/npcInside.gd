extends NPC


func _ready() -> void:
	$AnimatedSprite2D.play("npc_front")


func _interact() -> void:
	var start_node: String = "start"
	
	if GameState.flags.get("collected_Bazooka", false):
		start_node = "freakout"

	ConversationWindow.start_dialogue(dialogue, start_node)


var dialogue = {
	"meta": {
		"name": "Brilliant Con Artist"
	},
	
	"start": {
		"text": "Hey, have you met Bob?",
		"choices": [],
		"next": "line2"
	},
	
	"line2": {
		"text": "He's a little weird but he's harmless.",
		"choices": [],
		"next": "line3"
	},

	"line3": {
		"text": "You should go talk to him, he's looking for someone who can help him.",
		"choices": [],
	},
	
	"freakout": {
		"text": "Whoa, you actually found that bazooka, did ya? Great job. Listen I might have a job for you.",
		"choices": [],
		"next": "freakout2"
	},
	
	"freakout2": {
		"text": "Come back here an hour later, ok?",
		"choices": [],
	},
}
