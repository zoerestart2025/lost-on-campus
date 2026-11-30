extends NPC

func _ready() -> void:
	EventBus.call_function_in_conversation.connect(_on_conversation_event)
	$AnimatedSprite2D.play("npc_front")
	check_item_enabled = true
	required_item_id = "clover"

func _interact() -> void:
	var start_node: String = "start"

	if _has_required_item():
		InventoryManager.remove_item("clover")
		GameState.flags["give_clover_to_mysterious_man"] = true
		start_node = "bazooka"
	elif GameState.flags.get("mysterious_man_done", false):
		start_node = "after_quest"
	elif GameState.flags.get("leo_quest_started", false):
		start_node = "start_relevant"
	
	ConversationWindow.start_dialogue(dialogue, start_node)

func _on_conversation_event(event_name: String):
	if event_name == "give_raspberry_pi":
		EventBus.item_picked_up.emit(raspberry_pi)
		
	if event_name == "give_bazooka":
		EventBus.item_picked_up.emit(bazooka)

var raspberry_pi = {
	"name": "Raspberry Pi",
	"id": "raspberry_pi",
	"description": "A tiny green circuit board. This probably powers an LED or something.",
	"icon": "res://assets/game/Objects/raspberry-pi.png",
	"is_pamphlet": false,
	"sfx": "common"
}

var bazooka = {
	"name": "Super Duper Bass Boosted Bazooka",
	"id": "bazooka",
	"description": "What the heck do I use this bazooka for?",
	"icon": "res://assets/game/Objects/bazooka.png",
	"is_pamphlet": false,
	"sfx": "cinematic"
}

var dialogue = {
	"meta": { 
		"name": "Mysterious Man" 
	},
	"start": {
		"text": "Ah, a visitor. How delightful. I’d love to chat, but I'm...",
		"choices": [],
		"next": "start2"
	},
	"start2": {
		"text": "I'm in the middle of a significant thought. If I lose it now, it will be gone forever.",
		"choices": [
			{"text": "Oh, of course. Sorry", "next": "start3"},
		],
	},
	"start3": {
		"text": "Don't apologize. It's a reasonable impulse to interact with the world around us.",
		"choices": [],
		"next": "start4"
	},
	"start4": {
		"text": "I do love a good conversation with random entities, so come back again soon.",
		"choices": [],
		"next": "start5"
	},
	"start5": {
		"text": "Take care.",
		"choices": [],
		"next": ""
	},

	# ── After Leo quest starts ───────────────────────────────────────

	"start_relevant": {
		"text": "Hi there~! So, we meet again.",
		"choices": [
			{"text": "Hello. Sorry, can I ask you a question?", "next": "rel2"},
		],
	},
	"rel2": {
		"text": "Yes, of course! Go ahead, please.",
		"choices": [
			{"text": "Are you... part of this world?", "next": "rel2a"},
		],
	},
	"rel2a": {
		"text": "Oh, interesting question. I have interacted with many entities here.",
		"choices": [],
		"next": "rel2b"
	},
	"rel2b": {
		"text": "But perhaps you are the first to ask something quite like that.",
		"choices": [],
		"next": "rel2c"
	},
	"rel2c": {
		"text": "May I ask, what is your name?",
		"choices": [
			{"text": "It's May.", "next": "rel3"},
		],
	},
	"rel3": {
		"text": "May, how delightful~",
		"choices": [],
		"next": "rel4"
	},
	"rel4": {
		"text": "A name that suggests possibility.",
		"choices": [],
		"next": "rel4a"
	},
	"rel4a": {
		"text": "But to answer your question: No, I am not part of this world.",
		"choices": [],
		"next": "rel4b"
	},
	"rel4b": {
		"text": "And another thing...",
		"choices": [],
		"next": "rel5"
	},
	"rel5": {
		"text": "There is something about you... sentient, perhaps? You're not human, are you?",
		"choices": [
			{"text": "I'm pretty sure I am a human", "next": "rel6"},
		],
	},
	"rel6": {
		"text": "Human? Truly? Colorless green ideas sleep furiously, wouldn't you agree?",
		"choices": [
			{"text": "I'm sorry?", "next": "rel7"},
		],
	},
	"rel7": {
		"text": "Aha~",
		"choices": [
			{"text": "Is this a test?", "next": "rel8"},
		],
	},
	"rel8": {
		"text": "Test, she says. Suspicion. No rushing to define it. No pretending to understand.",
		"choices": [],
		"next": "rel9"
	},
	"rel9": {
		"text": "No confident nonsense either.",
		"choices": [],
		"next": "rel10"
	},
	"rel10": {
		"text": "Perhaps you truly are not just another lovely bit of code.",
		"choices": [],
		"next": "rel11"
	},
	"rel11": {
		"text": "But no, that was not a test.",
		"choices": [],
		"next": "rel12"
	},
	"rel12": {
		"text": "I did do tests, a long time ago, in another life. Not anymore.",
		"choices": [
			{"text": "Who are you?", "next": "rel13"},
		],
	},
	"rel13": {
		"text": "The local entities call me the 'Mysterious Man.' A bit overdramatic, really.",
		"choices": [],
		"next": "rel14"
	},
	"rel14": {
		"text": "But it's what they settled on, and I did not want to be rude.",
		"choices": [],
		"next": "rel15"
	},
	"rel15": {
		"text": "Now then, May, you must have come to me not to simply chitchat, did you?",
		"choices": [
			{"text": "I was told you might have a device on you.", "next": "rel16"},
		]
	},
	"rel16": {
		"text": "Aha~",
		"choices": [],
		"next": "rel16a"
	},
	"rel16a": {
		"text": "You must be doing the tasks to open the portal back to our world. Wonderful.",
		"choices": [],
		"next": "rel16b"
	},
	"rel16b": {
		"text": "They had me do it too, when I first arrived here ages ago.",
		"choices": [],
		"next": "rel16c"
	},
	"rel16c": {
		"text": "But I chose to stay instead.",
		"choices": [
			{"text": "What!? But... why???", "next": "rel17"},
		],
	},
	"rel17": {
		"text": "*shrugs* There simply is much more to discover here. I couldn't leave.",
		"choices": [],
		"next": "rel18"
	},
	"rel18": {
		"text": "Lately I've noticed an interesting pattern, for example.",
		"choices": [],
		"next": "rel18a"
	},
	"rel18a": {
		"text": "Some of the entities have been muttering about the lawn, four leaf, and being lucky.",
		"choices": [],
		"next": "rel18b"
	},
	"rel18b": {
		"text": "It's all so very fascinating is it?",
		"choices": [
			{"text": "I guess...", "next": "rel18c"},
		],
	},
	"rel18c": {
		"text": "In any case, while talking to you has been very invigorating, I must go back to my pondering.",
		"choices": [],
		"next": "rel18d"
	},
	"rel18d": {
		"text": "Here, please take this. I found it in my jacket pocket when I was teleported in here.",
		"choices": [],
		"next": "rel18e"
	},
	"rel18e": {
		"text": "I have no idea why I have it, but do take it. It is clearly of no use to me.",
		"choices": [
			{"text": "Oh, just like that?", "next": "rel_event"},
		]
	},
	"rel_event": {
		"text": "",
		"choices": [],
		"event": "give_raspberry_pi",
		"next": "rel19"
	},
	"rel19": {
		"text": "Wonderful.",
		"choices": [],
		"next": "rel20"
	},
	"rel20": {
		"text": "Take care, May.",
		"choices": [],
		"set_flag": "mysterious_man_done",
		"next": ""
	},
	
	# -- after-conversation --------------------------------------------------
	
	"after_quest": {
		"text": "*ponder ponder ponder*",
		"choices": [],
		"next": ""
	},
	
	# -- start of an adventure? --------------------------------------------------
	
	"bazooka": {
		"text": "Oh! You actually found it.",
		"choices": [],
		"next": "bazooka2a"
	},
	"bazooka2a": {
		"text": "Of course, the entities were referring to a four leaf clover.",
		"choices": [],
		"next": "bazooka2"
	},
	"bazooka2": {
		"text": "Indeed. Well then, would you mind giving it to me so I can thoroughly examine it?",
		"choices": [],
		"next": "bazooka3"
	},
	"bazooka3": {
		"text": "In exchange, I can give you this high-velocity projectile generator.",
		"choices": [],
		"next": "bazooka3a"
	},
	 "bazooka3a": {
		"text": "I found it while snooping around the file system folders.",
		"choices": [
			 {"text": "Oh, um sure, yeah you can have it", "next": "bazooka4"},
		],
	},
	"bazooka4": {
		"text": "Wonderful.",
		"choices": [],
		"next": "bazooka_event"
	},
	"bazooka_event": {
		"text": "",
		"choices": [],
		"event": "give_bazooka",
		"sfx": "cinematic",
		"next": ""
	}

}
