extends NPC

func _ready() -> void:
	$AnimatedSprite2D.play("npc_left")
	check_item_enabled = false
	EventBus.call_function_in_conversation.connect(_on_conversation_event)

func _interact() -> void:
	var start_node: String = "start"

	if GameState.flags.get("professor_mensa_completed", false):
		start_node = "after_quest"

	ConversationWindow.start_dialogue(dialogue, start_node)


func _on_conversation_event(event_name: String):
	if event_name == "give_dorm_key":
		# This signal is for soundManager to pick up
		EventBus.item_picked_up.emit(dorm_key)


var dorm_key = {
	"name": "Dorm Key",
	"id": "dorm_key",
	"description": "A key to enter the dorms. Somehow, it looks strangely familiar.",
	"icon": "res://assets/game/Objects/dorm-key.png",
	"is_pamphlet": false,
	"sfx" : "common"
}


var dialogue = {
	# ── Professor sits next to May ───────────────────────────────────
	
	"meta": {
		"name": "The Professor"
	},
	"start": {
		"text": "Hello, young lady.",
		"choices": [
			{"text": "Um, hi there", "next": "line2"}
		]
	},
	"line2": {
		"text": "You're new here, aren't you?",
		"choices": [
			{"text": "It's that obvious?", "next": "line3a"},
			{"text": "Yes, you could say I just arrived...", "next": "line3b"}
		]
	},
	"line3a": {
		"text": "A little.",
		"choices": [],
		"next": "line3aa"
	},
	"line3aa": {
		"text": "You have the look of someone who just discovered what a Campus Card is.",
		"choices": [],
		"next": "line4"
	},
	"line3b": {
		"text": "I certainly could say that.",
		"choices": [],
		"next": "line4"
	},
	"line4": {
		"text": "But do not worry.",
		"choices": [],
		"next": "line5"
	},
	"line5": {
		
		"text": "I know exactly why you're here, May.",
		"choices": [
			{"text": "I guess no point asking how you also know my name...", "next": "line6"}
		],
	},
	"line6": {
		"text": "Well, I know your name because I am the one who transported you here.",
		"choices": [
			{"text":"It was you!", "next": "line7"},
		]
	},
	"line7": {
		"text": "Yes, it was me.",
		"choices": [
			{"text":"But why?", "next": "line8"},
		],
	},
	"line8": {
		"text": "I was programmed by some students at this university to help propsective students.",
		"choices": [],
		"next": "line9"
	},
	"line9": {
		"text": "They wanted people to experience a feel of the university before enrolling.",
		"choices": [],
		"next": "line9a"
	},
	"line9a": {
		"text": "People like you, May.",
		"choices": [],
		"next": "line9aa"
	},
	"line9aa": {
		"text": "When you clicked on that link to learn more about the university,",
		"choices": [],
		"next": "line9aaa"
	},
	"line9aaa": {
		"text": "you were transported to this virtual campus.",
		"choices": [
			{"text":"But how were you able to bring me here?", "next": "line9b"},
		],
	},
	"line9b": {
		"text": "It is still actually a mystery to the student team who made me.",
		"choices": [],
		"next": "line10"
	},
	"line10": {
		"text": "I have somehow attained a power beyond even the highest administrator privileges.",
		"choices": [],
		"next": "line11"
	},
	"line11": {
		"text": "Perhaps, even root access to reality itself.",
		"choices": [],
		"next": "line12"
	},
	"line12": {
		"text": "*winks*",
		"choices": [
			{"text":"...", "next": "line12a"},
		],
	},
	"line12a": {
		"text": "But that is neither here nor there.",
		"choices": [],
		"next": "line13"
	},
	"line13": {
		"text": "I am sure you must be wondering, how you can get back home?",
		"choices": [
			{"text":"*nods eagerly*", "next": "line14"},
		]
	},
	"line14": {
		"text": "You must complete every quest in this world. Each one teaches you something about studying here",
		"choices": [],
		"next": "line15a"
	},
	"line15a": {
		"text": "Finish all quests and I will appear once again to open a portal back to the outside world.",
		"choices": [],
		"next": "line15b"
	},
	"line15b": {
		"text": "You've done well here in the Mensa.",
		"choices": [],
		"next": "line16"
	},
	"line16": {
		"text": "Your next destination is the student dorms.",
		"choices": [],
		"next": "line17"
	},
	"line17": {
		"text": "Here, take this key. It will get you in.",
		"choices": [],
		"next": "event1"
	},
	"event1": {
		"event": "give_dorm_key",
		"set_flag": "dorm_key",
		"next": "line17a"
	},
	"line17a": {
		"text": "Good luck and enjoy the experience, May.",
		"choices": [
			{"text":"Wait, I didn't actually catch your name", "next": "line18"},
		],
	},
	"line18": {
		"text": "You can call me Professor.",
		"choices": [
			{"text":"Just Professor?", "next": "line18a"},
		],
	},
	"line18a": {
		"text": "Just Professor.",
		"choices": [
			{"text":"Hmmm...", "next": "line18c"},
		],
	},
	"line18c": {
		"text": "What is it, dear child?",
		"choices": [
			{"text":"I dunno, it just seemed so anticlimactic.", "next": "line18d"},
		]
	},
	"line18d": {
		"text": "It is simply the will of the creator.",
		"choices": [],
		"next": "line18dd"
	},
	"line18dd": {
		"text": "But let us not dwell on such implementation details.",
		"choices": [],
		"next": "line19"
	},
	"line19": {
		"text": "I'll see you again when the time is right. Good luck, May.",
		"choices": [],
		"set_flag": "professor_mensa_completed",
		"next": "",
	},

	# ── After Mensa fully done ───────────────────────────────────────

	"after_quest": {
		"text": "You're still here? The dorms are waiting, May.",
		"choices": [
			{"text": "Just taking it all in.", "next": "after_a"},
			{"text": "On my way!", "next": "after_b"}
		]
	},
	"after_a": {
		"text": "Good. Curiosity is a great quality in a student. But don't take too long.",
		"choices": [],
		"next": ""
	},
	"after_b": {
		"text": "Good. I'll see you on the other side.",
		"choices": [],
		"next": ""
	},
}
