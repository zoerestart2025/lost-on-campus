extends NPC

func _ready() -> void:
	$AnimatedSprite2D.play("npc_front")
	check_item_enabled = true
	required_item_id = "debit_card"
	EventBus.call_function_in_conversation.connect(_on_conversation_event)

func _interact() -> void:
	var start_node: String = "start"

	if GameState.flags.get("diego_quest_done", false):
		start_node = "after_quest"
	elif GameState.flags.get("new_diego_campus_card", false):
		start_node = "return_card"
	elif _has_required_item():
		start_node = "remind_quest"
	elif GameState.flags.get("diego_quest_started", false):
		start_node = "remind_quest"

	ConversationWindow.start_dialogue(dialogue, start_node)


func _on_conversation_event(event_name: String):
	if event_name == "give_diego_campus_card":
		print("give_diego_campus_card is called")
		
		# This signal is for soundManager to pick up
		EventBus.item_picked_up.emit(diego_campus_card)
		return
	
	
	if event_name == "give_debit_card":
		# This signal is for soundManager to pick up
		EventBus.item_picked_up.emit(debit_card)
		return
	
	if event_name == "show_inventory_hint":
		EventBus.diego_quest_started.emit()
		return
	
	if event_name == "notify_pamphlet_campus_card":
		EventBus.item_picked_up.emit(campus_card_pamphlet)
		return
	
	if event_name == "show_pamphlet_campus_card":
		EventBus.give_pamphlet.emit(campus_card_pamphlet)
		return
	
	if event_name == "return_campus_card":
		if InventoryManager.has_item_id("new_diego_campus_card"):
			InventoryManager.remove_item("new_diego_campus_card")
			print("diego_campus_card has been deleted")
		return
	
	if event_name == "return_debit_card":
		if InventoryManager.has_item_id("debit_card"):
			InventoryManager.remove_item("debit_card")
			print("diego_debit_card has been deleted")
		return
	
	if event_name == "emit_quest_done":
		print("emit_quest_done")
		EventBus.quest_completed.emit()

var diego_campus_card = {
	"name": "Diego's campus card",
	"id": "diego_campus_card",
	"description": "Diego's campus card. His face is not bad.",
	"icon": "res://assets/game/Objects/diego_campus_card.png",
	"is_pamphlet": false,
	"sfx" : "common"
}

var debit_card = {
	"name": "Diego's debit card",
	"id": "debit_card",
	"description": "Diego gave this card. How can I use this...",
	"icon": "res://assets/game/Objects/diego_debit_card.png",
	"is_pamphlet": false,
	"sfx" : "common"
}


var campus_card_pamphlet = {
	"name": "Campus Card Pamphlet",
	"id": "Pamphlet 1",
	"description": "Info about the campus card. Space to read more!",
	"icon": "res://assets/game/Objects/pamphlet.png",
	"is_pamphlet": true,
	"pamphlet_title": "Campus Card Info",
	"pamphlet_content": "A campus card is used for many things. You can use it to buy food at the Mensa, print documents at the library, open some classrooms available to students, and even perhaps open portals to new dimensions. This card must be reactivated every semester, and can be recharged at card machines that can be found in the campus library and Building 1.",
	"pamphlet_image": "res://assets/game/UI/pamphlet-campus-card.jpg",
	"sfx" : "achievement"
}


var dialogue = {
	"meta": {
		"name": "Diego"
	},
	"start": {
		"sfx": "greeting1",
		"text": "Oh, hi there!",
		"choices": [
			{"text": "Erm... hello...?", "next": "line2"},
		],
	},
	"line2": {
		"text": "Yes, hallo, hi, hello!",
		"choices": [],
		"next": "line3"
	},
	"line3": {
		"text": "My name is Diego.",
		"choices": [],
		"next": "line4"
	},
	"line4": {
		"text": "...",
		"choices": [],
		"next": "line5"
	},
	"line5": {
		"text": "Hello? You ok?",
		"choices": [
			{"text": "Hi, yes, sorry. I'm just a little... shaken", "next": "line6"}
		]
	},
	"line6": {
		"text": "Oh? What happened?",
		"choices": [
			{"text": "I think... I got sucked into a computer. Through a university website...?", "next": "line7"},
		],
	},
	"line7": {
		"text": "Uh oh, that doesn't sound good!",
		"choices": [
			{"text": "Um... where are we actually?", "next": "line8"},
		],
	},
	"line8": {
		"text": "Where are we?",
		"choices": [],
		"next": "line9"
	},
	"line9": {
		"text": "Why, we're at the TH Aschaffenburg campus!",
		"choices": [],
		"next": "line10"
	},
	"line10": {
		"text": "Where else would we be?",
		"choices": [
			{"text": "Right, of course", "next": "line11"},
		],
	},
	"line11": {
		"text": "In fact,",
		"choices": [],
		"next": "line12"
	},
	"line12": {
		"text": "You're standing in front of the...",
		"choices": [],
		"next": "line13"
	},
	"line13": {
		"text": "*dramatic pause*",
		"choices": [],
		"next": "line14"
	},
	"line14": {
		"text": "...MENSA!!",
		"choices": [],
		"next": "line15"
	},
	"line15": {
		"text": "*smiles aggresively*",
		"choices": [
			{"text": "Ok...? Sorry, what is a Mensa?", "next": "line16"},
		],
	},
	"line16": {
		"text": "What!? You don't know the Mensa?",
		"choices": [],
		"next": "line17"
	},
	"line17": {
		"text": "Oh, right. You must be one of them new international students.",
		"choices": [
			{"text": "Well, sorry, actually, like I said, I got telep-", "next": "line18"},
		],
		"next": "line18"
	},
	"line18": {
		"text": "But don't worry, I, Diego, can tell you all about it.",
		"choices": [],
		"next": "line19"
	},
	"line19": {
		"text": "So, Mensa is just the german word for 'student canteen'.",
		"choices": [],
		"next": "line20"
	},
	"line20": {
		"text": "It's where students here go to get something to eat.",
		"choices": [
			{"text": "Oh ok, that makes sense, I guess", "next": "line21"},
		],
	},
	"line21": {
		"text": "And since you're new, you probably don't know this",
		"choices": [],
		"next": "line22"
	},
	"line22": {
		"text": "But you need a student card to eat the Mensa.",
		"choices": [],
		"next": "line23"
	},
	"line23": {
		"text": "Sorry",
		"choices": [],
		"next": "line24"
	},
	"line24": {
		"text": "I meant, eat AT the Mensa.",
		"choices": [],
		"next": "line25"
	},
	"line25": {
		"text": "Anyway,",
		"choices": [],
		"next": "line26"
	},
	"line26": {
		"sfx": "stomach",
		"text": "You look like you could eat right now.",
		"choices": [
			{"text": "Erm, now that you mention it...", "next": "line27"},
		]
	},
	"line27": {
		"text": "You probably don't have your card activated yet.",
		"choices": [],
		"next": "line29"
	},
	"line29": {
		"text": "So I, Diego, shall give you my campus card.",
		"choices": [],
		"next": "line30"
	},
	"line30": {
		"text": "*smiles beatifically*",
		"choices": [
			{"text": "Wait, why?", "next": "line31"},
		],
	},
	"line31": {
		"text": "So you can eat, silly!",
		"choices": [
			{"text": "I mean, I can't possibly-", "next": "line32"},
		]
	},
	"line32": {
		"text": "Oh, never you mind it! Here, take the card.",
		"choices": [],
		"next": "line33"
	},
	"line33": {
		"text": "Handle it with care! That is my face on there and I think it turned out well.",
		"choices": [],
		"next": "event1"
	},
	"event1": {
		"event": "give_diego_campus_card",
		"set_flag": "diego_campus_card",
		"text": "",
		"choices": [],
		"next": "line34",
	},
	"line34": {
		"text": "Oh and my campus card doesn't have credits at the moment",
		"choices": [],
		"next": "line35",
	},
	"line35": {
		"text": "There's a card machine in the Mensa right by the entrance. You can't miss it.",
		"choices": [],
		"next": "line36",
	},
	"line36": {
		"text": "You can use my debit card to top up my campus card. Here, take it. Pin is 5858.",
		"choices": [
			{"text": "Wait, what? I can't possibly take this...", "next": "line37"},
		],
	},
	"line37": {
		"text": "Why not?",
		"choices": [
			{"text": "Because we just met forty seconds ago. We're strangers!", "next": "line38"},
		],
	},
	"line38": {
		"text": "Don't worry about it. You're actually helping me out.",
		"choices": [],
		"next": "line39"
	},
	"line39": {
		"text": "For some reason, I am unable to move from this spot.",
		"choices": [],
		"next": "line40"
	},
	"line40": {
		"text": "It seems I'm stuck here for the forseeable future.",
		"choices": [
			{"text": "...that's kinda weird.", "next": "line40a"},
		]
	},
	"line40a": {
		"text": "But it feels like the universe is telling me that you taking my cards is important somehow.",
		"choices": [],
		"next": "line41"
	},
	"line41": {
		"text": "So please! Help me top up my card. Take it, I won't take no for an answer.",
		"choices": [],
		"next": "event2"
	},
	"event2": {
		"event": "give_debit_card",
		"text": "",
		"choices": [],
		"next": "line42",
	},
	"line42": {
		"text": "Now go forth, my new friend, and top up. And get some nice food for yourself!",
		"choices": [
			{"text": "If you insist...", "next": "event_hint"},
		],
		"set_flag": "diego_quest_started"
	},
	"event_hint": {
	"event": "show_inventory_hint",
	"text": "",
	"choices": [],
	"next": ""
},

	# ── Reminder ────────────────────────────────────────────────────

	"remind_quest": {
		"text": "You're back! Is my card all topped up?",
		"choices": [
			{"text": "Sorry, what was I supposed to do again?", "next": "remind_task"},
			{"text": "Just walking past.", "next": "remind_bye"},
		],
	},
	"remind_task": {
		"text": "Card Machine inside Mensa. Enter My debit card. Pin 5858. Go get some food!",
		"choices": [],
		"next": "",
	},
	"remind_bye": {
		"text": "Cool cool. I will just stand here. Quietly. Waiting. No rush!",
		"choices": [],
		"next": "remind_bye2",
	},
	"remind_bye2": {
		"text": "*stares*",
		"choices": [],
		"next": "",
	},

	# ── Return after topping up ──────────────────────────────────────

	"return_card": {
		"event": "return_campus_card",
		"text": "You returned! Did it work? Tell me it worked.",
		"choices": [
			{"text": "*Hands over card*", "next": "return_card2"},
		],
	},
	"return_card2": {
		"text": "Oh it did work, awesome!",
		"choices": [],
		"next": "return_card2a",
	},
	"return_card2a": {
		"text": "I was totally not worried at all about the card not working, ha ha ha",
		"choices": [],
		"next": "return_card3",
	},
	"return_card3": {
		"event": "return_debit_card",
		"text": "And you brought back the debit card, too!",
		"choices": [
			{"text": "Of course!", "next": "return_card4"},
		],
	},
	"return_card4": {
		"text": "Here. Apparently, I'm supposed to give you this pamphlet.",
		"choices": [],
		"set_flag": "diego_quest_done",
		"next": "return_card4a",
	},
	"return_card4a": {
		"text": "It has the info you need about the Campus Card!",
		"choices": [],
		"event": "give_pamphlet_campus_card",
		"set_flag": "diego_quest_done",
		"next": "event3",
	},
	"event3": {
		"name": "",
		"text": "",
		"choices": [],
		"event": "notify_pamphlet_campus_card",
		"next": "event4",
	},
	"event4": {
		"name": "",
		"text": "",
		"choices": [],
		"event": "show_pamphlet_campus_card",
		"next": "return_card5",
	},
	"return_card5": {
		"text": "Good luck out there, May. You are doing great for someone who just arrived here!",
		"choices": [
			{"text": "Wait, how did you know my name?", "next": "return_card6"},
		],
	},
	"return_card6": {
		"text": "Why, everybody here knows your name!",
		"choices": [
			{"text": "But... how?", "next": "return_card7"},
		],
	},
	"return_card7": {
		"text": "Ha ha ha!",
		"choices": [],
		"next": "return_card8",
	},
	"return_card8": {
		"text": "Anyway, go and explore more of the campus.",
		"choices": [],
		"next": "return_card9",
	},
	"return_card9": {
		"text": "Check out the main field, too. You'll find it interesting, I'm sure.",
		"choices": [],
		"next": "return_card10",
	},
	"return_card10": {
		"text": "Tschüss!",
		"choices": [],
		"event": "emit_quest_done",
	},

	# ── After quest done ─────────────────────────────────────────────

	"after_quest": {
		"text": "Hey! Still alive out there?",
		"choices": [
			{"text": "Somehow, yes.", "next": "after_quest_good"},
			{"text": "I have so many questions.", "next": "after_quest_overwhelmed"},
		],
	},
	"after_quest_good": {
		"text": "That's the spirit. Did the pamphlet help?",
		"choices": [
			{"text": "Yes, it was very informative.", "next": "after_quest_good2"},
		],
	},
	"after_quest_good2": {
		"text": "Awesome! Good luck, May.",
		"choices": [],
	},
	"after_quest_overwhelmed": {
		"text": "Don't worry, that's normal.",
		"choices": [],
		"next": "after_quest_overwhelmed2",
	},
	"after_quest_overwhelmed2": {
		"text": "Everyone feels like that at first.",
		"choices": [],
		"next": "after_quest_overwhelmed3",
	},
	"after_quest_overwhelmed3": {
		"text": "It gets easier! Probably.",
		"choices": [	],
	},
}
