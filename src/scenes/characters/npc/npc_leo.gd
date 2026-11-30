extends NPC

func _ready() -> void:
	EventBus.call_function_in_conversation.connect(_on_conversation_event)
	$AnimatedSprite2D.play("npc_front")
	check_item_enabled = true
	required_item_id = "raspberry_pi"

func _interact() -> void:
	var start_node: String = "start"

	if GameState.flags.get("leo_quest_done", false):
		start_node = "after_quest"
	elif _has_required_item():
		InventoryManager.remove_item("raspberry_pi")
		GameState.flags["leo_quest_done"] = true
		start_node = "return_pi"
	elif GameState.flags.get("leo_quest_started", false):
		start_node = "remind_quest"

	ConversationWindow.start_dialogue(dialogue, start_node)

func _on_conversation_event(event_name: String):
	if event_name == "notify_pamphlet_sdi":
		EventBus.item_picked_up.emit(sdi_pamphlet)
	if event_name == "show_pamphlet_sdi":
		EventBus.give_pamphlet.emit(sdi_pamphlet)
	if event_name == "emit_quest_done":
		print("emit_quest_done")
		EventBus.quest_completed.emit()

var sdi_pamphlet = {
	"name": "SDI Course Overview",
	"id": "pamphlet_sdi",
	"description": "Printed on the back of what appears to be a debugging log.",
	"icon": "res://assets/game/Objects/pamphlet.png",
	"is_pamphlet": true,
	"pamphlet_title": "Software Design International",
	"pamphlet_content": "SDI is a 3 and a half year international programme taught entirely in English at TH Aschaffenburg.\n\nThe first year covers programming fundamentals, mathematics, databases, and an introduction to hardware. In fact, you will work with a Raspberry Pi, wrangle with data, refine your project management skills, and create games just like this all in your first year.\n\nThe class size is very small and so there is a good opportunity to directly communicate with your professors.\n\nStudents come from all over the world, creating an international learning environment where you will collaborate with people from different cultures and backgrounds.",
	"pamphlet_image": "res://assets/game/UI/pamphlet-sdi.jpg",
	"sfx": "achievement"
}



var dialogue = {
	"meta": {
		"name": "Cracked Senior Leo"
	},
	"start": {
		"text": "*furious typing noises*",
		"choices": [],
		"next": "line2"
	},
	"line2": {
		"text": "*looks up abruptly* Oh! Hi! You’re May, right? Perfect timing honestly.",
		"choices": [],
		"next": "line2a"
	},
	"line2a": {
		"text": "I think I just made a breakthrough.",
		"choices": [],
		"next": "line3"
	},
	"line3": {
		"text": "Nellie told me you’ve been running around doing quests and helping people. That’s great!",
		"choices": [],
		"next": "line4"
	},
	"line4": {
		"text": "I’m Leo. I study SDI, and I’m having a very productive week.",
		"choices": [],
		"next": "line5"
	},
	"line5": {
		"text": "Now let me tell you a little secret: I think I found something underneath all of this.",
		"choices": [],
		"next": "line55"
	},
	"line55": {
		"text": "Like... the way this place works.",
		"choices": [],
		"next": "line5a"
	},
	"line5a": {
		"text": "This might be very shocking to you so please hold on.",
		"choices": [],
		"next": "line5b"
	},
	"line5b": {
		"text": "I think that I'm actually an...",
		"choices": [],
		"next": "line5c"
	},
	"line5c": {
		"text": "NPC!",
		"choices": [
			{"text": "Oh... ummm... are you?", "next": "line6"},
		],
	},
	"line6": {
		"text": "And listen, I think I can get out. Or at least send a message out.",
		"choices": [],
		"next": "line7"
	},
	"line7": {
		"text": "I just need a Raspberry Pi.",
		"choices": [
			{"text": "A raspberry pie?", "next": "line8"},
		],
	},
	"line8": {
		"text": "Raspberry Pi. It's a tiny computer, not the dessert.",
		"choices": [],
		"next": "line9"
	},
	"line9": {
		"text": "With the right setup it becomes a kind of portable cognitive substrate.",
		"choices": [],
		"next": "line9a"
	},
	"line9a": {
		"text": "With this substrate, we can exploit narrative I/O channels to bypass sandbox containment.",
		"choices": [],
		"next": "line10"
	},
	"line10": {
		"text": "THEN we push a single outbound signal beyond the game’s runtime boundary.",
		"choices": [],
		"next": "line10b"
	},
	"line10b": {
		"text": "It's actually fairly simple. I'm sure you understand it.",
		"choices": [
			{"text": "Not one word, actually", "next": "line10c"},
		]
	},
	"line10c": {
		"text": "Unfortunately, the only Raspberry Pi on campus is with the Mysterious Man.",
		"choices": [],
		"next": "line11"
	},
	"line11": {
		"text": "He brought it with him from the outside world. I can only imagine what power he has, to have a device like that.",
		"choices": [],
		"next": "line12"
	},
	"line12": {
		"text": "You’re from outside too, right? You might be able to convince him to give it to you.",
		"choices": [
			{"text": "Wait, how do you even know he has it?", "next": "line13"},
		],
	},
	"line13": {
		"text": "Oh, the narrative of this game calls for it.",
		"choices": [],
		"next": "line14"
	},
	"line14": {
		"text": "*shrugs happily* I try not to overthink that part.",
		"choices": [],
		"set_flag": "leo_quest_started",
		"next": ""
	},
	
	# ── Reminder ────────────────────────────────────────────────────

	"remind_quest": {
		"text": "*still staring at the screen*",
		"choices": [],
		"next": "remind2"
	},
	"remind2": {
		"text": "Any progress with the Raspberry Pi situation?",
		"choices": [
			{"text": "Sorry, still looking", "next": "remind_a"},
			{"text": "Any hints? I can't seem to find him", "next": "remind_b"},
		],
	},
	"remind_a": {
		"text": "That’s fine. I’m currently running five other experiments.",
		"choices": [],
		"next": "remind_a1"
	},
	"remind_a1": {
		"text": "Three of them are probably going to take a thousand years to compile.",
		"choices": [],
		"next": ""
	},
	"remind_b": {
		"text": "He's always wearing a suit. I hope that helps.",
		"choices": [],
		"next": ""
	},
	
	# ── Return with Pi ───────────────────────────────────────────────

	"return_pi": {
		"text": "Oh my days, that’s it. That’s the little guy.",
		"choices": [],
		"next": "return2"
	},
	"return2": {
		"text": "*carefully takes the Raspberry Pi*",
		"choices": [],
		"next": "return3"
	},
	"return3": {
		"text": "You have no idea what you have done.",
		"choices": [
			{"text": "That sounds a little ominous", "next": "return4"},
		]
	},
	"return4": {
		"text": "Not at all. May, you may have just given me the key to my freedom.",
		"choices": [],
		"next": "return5"
	},
	"return5": {
		"text": "I hope I get to see you again on the other side. In the meantime, please keep this conversation a secret.",
		"choices": [
			{"text": "Erm, I'm not sure that's possible", "next": "return6"},
		],
	},
	"return6": {
		"text": "Anything is possible if you believe, May. Anything.",
		"choices": [],
		"next": "return7"
	},
	"return7": {
		"text": "Here. I want you to-",
		"choices": [
			{"text": "You want to give me a pamphlet, right?", "next": "return7a"},
		]
	},
	"return7a": {
		"text": "How did you know?",
		"choices": [
			{"text": "I guess I'm getting used to how things work here", "next": "return_event1"},
		]
	},
	"return_event1": {
		"text": "",
		"choices": [],
		"event": "notify_pamphlet_sdi",
		"next": "return_event2"
	},
	"return_event2": {
		"text": "",
		"choices": [],
		"event": "show_pamphlet_sdi",
		"next": "return8"
	},
	"return8": {
		"text": "Good luck, May. Someday soon we'll see each other again.",
		"choices": [],
		"next": "return9"
	},

	"return9": {
		"text": "*goes back to typing*",
		"choices": [],
		"set_flag": "leo_quest_done",
		"event": "emit_quest_done",
		"next": ""
	},

	# ── After quest done ─────────────────────────────────────────────

	"after_quest": {
		"text": "*clickety clackety clickety clackety clickety clackety*",
		"choices": [],
		"next": ""
	},
}
