extends NPC

func _ready() -> void:
	$AnimatedSprite2D.play("npc_front")
	check_item_enabled = false

func _interact() -> void:
	var start_node = "start"
	
	if GameState.flags.get("bug_lover_met", false):
		start_node = "repeat"
	
	ConversationWindow.start_dialogue(dialogue, start_node)

var dialogue = {
	"meta": {
		"name": "Bug Lover"
	},
	"start": {
		"text": "Hey. HEY. Do you like bugs?",
		"choices": [
			{"text": "I'm sorry, what?", "next": "line2"},
			{"text": "Not really, no", "next": "line2b"},
		],
	},
	"line2": {
		"text": "BUGS. Do you like them. It is a simple question.",
		"choices": [
			{"text": "I mean... they're okay I guess?", "next": "line3"},
		],
	},
	"line2b": {
		"text": "Ha! That's what everyone says before they see what's out on the lawn.",
		"choices": [
			{"text": "...the lawn?", "next": "line3"},
		],
	},
	"line3": {
		"text": "The lawn on this campus is incredible. INCREDIBLE.",
		"choices": [],
		"next": "line3a"
	},
	"line3a": {
		"text": "I found seventeen species this semester alone.",
		"choices": [
			{"text": "Wow. That's... a lot", "next": "line4"},
		],
	},
	"line4": {
		"text": "Last Tuesday I found one that knew how to use a move I have never seen before.",
		"choices": [],
		"next": "line4a"
	},
	"line4a": {
		"text": "Never documented. I wrote three pages about it.",
		"choices": [
			{"text": "A move?", "next": "line5"},
			{"text": "Actually, do you know where the dorms are?", "next": "dorms"},
		],
	},
	"line5": {
		"text": "Like an attack. It curled into a ball and launched itself at a leaf.",
		"choices": [],
		"next": "line5a"
	},
	"line5a": {
		"text": "It was devastatingly powerful.",
		"choices": [
			{"text": "That does sound kind of cool", "next": "line6"},
		],
	},
	"line6": {
		"text": "Kind of cool. KIND OF???",
		"choices": [],
		"sfx": "boom",
		"next": "line6a"
	},
	"line6a": {
		"text": "That bug is an apex predator in a three centimeter body!",
		"choices": [],
		"sfx": "boom",
		"next": "line6b"
	},
	"line6b": {
		"text": "I nearly cried.",
		"choices": [
			{"text": "...okay", "next": "line7"},
		],
		"sfx": "faaah",
	},
	"line7": {
		"text": "I have a journal. Sketches. Here, I can show you.",
		"choices": [
			{"text": "*looks at sketches*", "next": "line7b"},
			{"text": "I should probably get going.", "next": "ending"},
		],
	},
	"line7b": {
		"text": "Whaddaya think?",
		"choices": [],
		"next": "line7c"
	},
	"line7c": {
		"text": "Gorgeous, aren't they?",
		"choices": [
			{"text": "Weird. Do these bugs really exist?", "next": "line8"},
		],
	},
	"line8": {
		"text": "Of course! Hang out at the lawn some time and you'll see them fighting.",
		"choices": [],
		"next": "line8a"
	},
	"line8a": {
		"text": "At dusk the rare ones come out.",
		"choices": [
			{"text": "I'll keep that in mind.", "next": "ending"},
		],
	},
	"dorms": {
		"text": "Dorms?",
		"choices": [],
		"next": "dorms2"
	},
	"dorms2": {
		"text": "What do you need the dorms for?",
		"choices": [],
		"sfx": "huh",
		"next": "dorms3"
	},
	"dorms3": {
		"text": "The bugs are right here!",
		"choices": [
			{"text": "Erm, right. I should get going then.", "next": "ending"},
		],
	},
	"ending": {
		"text": "Gotcha.",
		"choices": [],
		"set_flag": "bug_lover_met",
		"next": "repeat"
	},
	"repeat": {
		"text": "*muttering*",
		"choices": [],
		"next": "ending3"
	},
	"ending3": {
		"text": "...carapace structure... evolves after leveling up...",
		"choices": [],
		"next": "ending4"
	},
	"ending4": {
		"text": "...and nobody even checks the grass...",
		"choices": [],
		"next": "ending5"
	},
	"ending5": {
		"text": "...four leaves... there is definitely something there...",
		"choices": [],
		"next": ""
	},
}
