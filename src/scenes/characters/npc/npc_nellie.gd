extends NPC

func _ready() -> void:
	EventBus.call_function_in_conversation.connect(_on_conversation_event)
	$AnimatedSprite2D.play("npc_front")
	check_item_enabled = true
	required_item_id = "plushie"

func _interact() -> void:
	var start_node: String = "start"

	if GameState.flags.get("nervous_nellie_quest_done", false):
		start_node = "after_quest"
	elif _has_required_item():
		InventoryManager.remove_item("plushie")
		GameState.flags["nervous_nellie_quest_done"] = true
		start_node = "return_plushie"
	elif GameState.flags.get("nervous_nellie_quest_started", false):
		start_node = "remind_quest"

	ConversationWindow.start_dialogue(dialogue, start_node)

func _on_conversation_event(event_name: String):
	if event_name == "notify_pamphlet_arrival":
		EventBus.item_picked_up.emit(arrival_pamphlet)
	if event_name == "show_pamphlet_arrival":
		EventBus.give_pamphlet.emit(arrival_pamphlet)
	if event_name == "emit_quest_done":
		print("emit_quest_done")
		EventBus.quest_completed.emit()

var arrival_pamphlet = {
	"name": "First Week in Aschaffenburg",
	"id": "pamphlet_arrival",
	"description": "A handwritten checklist. Someone has drawn a small bear in the corner.",
	"icon": "res://assets/game/Objects/pamphlet.png",
	"is_pamphlet": true,
	"pamphlet_title": "First Week in Aschaffenburg",
	"pamphlet_content": "1. Register at the Einwohnermeldeamt (residents registration office) within two weeks of moving in. Bring your passport and rental contract.\n\n2. Once you register, you will receive a tax identity number. You can use this to open a German bank account. \n\n3. Get a German SIM card as soon as possible. Many services require a local number.\n\n4. Find your nearest supermarket. There is a Kaufland within walking distance of the dorms.\n\n5. The university has an international office. They have seen every possible problem before. Go there first when something goes wrong.",
	"pamphlet_image": "res://assets/game/UI/pamphlet-arrival.png",
	"sfx": "achievement"
}

var dialogue = {
	"meta": {
		"name": "Nervous Nellie"
	},
	"start": {
		"text": "*staring off into space*",
		"choices": [],
		"next": "line2"
	},
	"line2": {
		"text": "*jumps* Oh! Oh wow. Hi. Hello. Sorry.",
		"choices": [],
		"sfx": "surprised",
		"next": "line3"
	},
	"line3": {
		"text": "I didn't hear you coming, sorry. Haha.",
		"choices": [],
		"next": "line4"
	},
	"line4": {
		"text": "I'm Nellie. Are you new? You look new. Sorry! didn't mean to pry.",
		"choices": [
			{"text": "No, that's alright! I'm May. And yes, very new.", "next": "line5"},
		]
	},
	"line5": {
		"text": "May! Hello, May!",
		"choices": [
			{"text": "Oh. You didn't know my name?", "next": "line5a"},
		],
	},
	"line5a": {
		"text": "Ah, should I? Did I forget? Oh my gosh, have we met before? I'm so sorry!",
		"choices": [
			{"text": "No no no, you're good!", "next": "line5b"},
		],
	},
	"line5b": {
		"text": "Phew, I was afraid I forgot something again. I always do. I'm such a mess, hahahahahahahahahahahahaha",
		"choices": [],
		"next": "line5c"
	},
	"line5c": {
		"text": "*chokes*",
		"choices": [],
		"next": "line5d"
	},
	"line5d": {
		"text": "*coughs for a minute straight*",
		"choices": [
			{"text": "Are you alright!?", "next": "line5e"},
		],
	},
	"line5e": {
		"text": "No, I'm fine really, don't worry about me.",
		"choices": [],
		"next": "line5f"
	},
	"line5f": {
		"text": "*awkwardly supresses another cough*",
		"choices": [],
		"next": "line5g"
	},
	"line5g": {
		"text": "Errr... are you a student here?",
		"choices": [
			{"text": "I was just about to ask the same thing!", "next": "line6"},
		]
	},
	"line6": {
		"text": "Oh, of course. Yes. Well, I'm on my third semester here",
		"choices": [],
		"next": "line6a"
	},
	"line6a": {
		"text": "And I was just writing this checklist. I have this whole list of things actually. Haha. A whole list!",
		"choices": [],
		"next": "line6b"
	},
	"line6b": {
		"text": "It's a bunch of stuff I wish someone had told me in week one.",
		"choices": [],
		"next": "line7"
	},
	"line7": {
		"text": "I was going to give it to the next new person I met. Which is you! Today is a good day.",
		"choices": [],
		"next": "line8"
	},
	"line8": {
		"text": "Except I lost Klaus. *frowns deeply*",
		"choices": [
			{"text": "Who is Klaus?", "next": "line9"},
		],
	},
	"line9": {
		"text": "My bear. A Small and green plushie. He's the only thing that helps me sleep. And now he's gone!",
		"choices": [],
		"next": "line11"
	},
	"line11": {
		"text": "I left him near the laundry room I think. Maybe the hallway. Maybe even somewhere else.",
		"choices": [],
		"next": "line11a"
	},
	"line11a": {
		"text": "Aaaaaaaaarrrrrggghhhhh, what should I dooooo?",
		"choices": [
			{"text": "I can help you find him", "next": "line11b"},
		],
	},
	"line11b": {
		"text": "*gasps*",
		"choices": [],
		"next": "line11c"
	},
	"line11c": {
		"text": "You would?",
		"choices": [
			{"text": "Of course! I will do my best", "next": "line12"},
		],
	},
	"line12": {
		"text": "You are an angel! I will give you the list when you find him. It is very very very helpful, I promise!",
		"choices": [],
		"next": "line12b"
	},
	"line12b": {
		"text": "Thank you! Thank you Thank you Thank you Thank you Thank you Thank you Thank you Thank you Thank y-",
		"choices": [],
		"sfx": "yippie",
		"next": "line12c"
	},
	"line12c": {
		"text": "*clasps May's hands and stares intently into her soul*",
		"choices": [],
		"next": "line13"
	},
	"line13": {
		"text": "*whispers* Thank you.",
		"choices": [],
		"set_flag": "nervous_nellie_quest_started",
		"next": ""
	},

	# ── Reminder ────────────────────────────────────────────────────

	"remind_quest": {
		"text": "*looks up with hope in her eyes*",
		"choices": [],
		"next": "remind2"
	},
	"remind2": {
		"text": "Any sign of him?",
		"choices": [
			{"text": "Still looking.", "next": "remind_a"},
			{"text": "Are you sure it was the laundry or hallway?", "next": "remind_b"},
		],
	},
	"remind_a": {
		"text": "Okay. Okay. That's okay. Haha. Hahaha. Hahahahahahahaha.",
		"choices": [],
		"next": "remind_a2"
	},
	"remind_a2": {
		"text": "He has been lost before. He always turns up.",
		"choices": [],
		"next": "remind_a3"
	},
	"remind_a3": {
		"text": "I believe that. I definitely believe that.",
		"choices": [],
		"next": ""
	},
	"remind_b": {
		"text": "Actually, now that you mention it...",
		"choices": [],
		"next": "remind_b2"
	},
	"remind_b2": {
		"text": "I was running up and down the stairs earlier. Maybe he fell under? Oh my gosh, my poor Klaus!",
		"choices": [],
		"next": "remind_b3"
	},
	"remind_b3": {
		"text": "*starts staring off into space*",
		"choices": [],
		"next": ""
	},

	# ── Return with plushie ──────────────────────────────────────────

	"return_plushie": {
		"text": "*sees Klaus and stands up immediately*",
		"choices": [],
		"next": "return2"
	},
	"return2": {
		"text": "KLAUS B BÄRENSTEIN, where have you been???",
		"choices": [
			{"text": "Oh, he has a full name....", "next": "return3"},
		],
	},
	"return3": {
		"text": "*takes him very carefully*",
		"choices": [],
		"next": "return4"
	},
	"return4": {
		"text": "Thank you. Thank you so much. Today got a lot better just now.",
		"choices": [],
		"next": "return5"
	},
	"return5": {
		"text": "Okay. The list. I promised the list. Where is the list? It must be here somewhere....",
		"choices": [],
		"next": "return6"
	},
	"return6": {
		"text": "Aha!",
		"choices": [],
		"next": "return7"
	},
	"return7": {
		"text": "Here you are! Here, it is all written down.",
		"choices": [],
		"next": "return_event1"
	},
	"return_event1": {
		"text": "",
		"choices": [],
		"event": "notify_pamphlet_arrival",
		"next": "return_event2"
	},
	"return_event2": {
		"text": "",
		"choices": [],
		"event": "show_pamphlet_arrival",
		"next": "return11"
	},
	"return11": {
		"text": "Thank you again, May. You are an angel. I love you.",
		"choices": [],
		"next": "return12"
	},
	"return12": {
		"text": "*freezes*",
		"choices": [],
		"next": "return13"
	},
	"return13": {
		"text": "I did not mean that. I meant it but not like that. You know what I mean.",
		"choices": [],
		"next": "return14"
	},
	"return14": {
		"text": "I say that sometimes, when I am happy. It just, er, it just comes out. Haha.",
		"choices": [],
		"next": "return15"
	},
	"return15": {
		"text": "I said it to a bus driver once.",
		"choices": [],
		"next": "return16"
	},
	"return16": {
		"text": "And well, yeah, he didn't respond.",
		"choices": [],
		"next": "return16a"
	},
	"return16a": {
		"text": "AWWWWWKWARRRRRRD, amirite?",
		"choices": [],
		"next": "return16b"
	},
	"return16b": {
		"text": "*coughs* Anyway...",
		"choices": [],
		"next": "return17"
	},
	"return17": {
		"text": "I'm just gonna... ummm, goodbye!",
		"choices": [],
		"set_flag": "nervous_nellie_quest_done",
		"event": "emit_quest_done",
		"next": ""
	},

	# ── After quest done ─────────────────────────────────────────────

	"after_quest": {
		"text": "May! I hope you are having a great day! Are you having a great day? I am having the best day!",
		"choices": [
			{"text": "Yes, actually, I am enjoying myself here", "next": "after_a"},
			{"text": "Thank you, Nellie", "next": "after_b"},
		],
	},
	"after_a": {
		"text": "I love that! That is so very great to hear. And look!",
		"choices": [],
		"next": "after_a2"
	},
	"after_a2": {
		"text": "*holds up Klaus* Klaus says good luck.",
		"choices": [],
		"next": ""
	},
	"after_b": {
		"text": "Have you talked to Leo, yet? He can be a bit intense, but that's just how people like him are, I guess.",
		"choices": [],
		"next": "after_b2"
	},
	"after_b2": {
		"text": "Hahahahahahahahahahahahahahahahahahahahahaahahahaha",
		"choices": [],
		"next": ""
	},
}
