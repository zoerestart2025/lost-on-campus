extends NPC

func _ready() -> void:
	$AnimatedSprite2D.play("npc_front")
	check_item_enabled = true
	required_item_id = "paint_bucket"
	EventBus.call_function_in_conversation.connect(_on_conversation_event)

func _interact() -> void:
	var start_node: String = "start"

	if GameState.flags.get("landlord_quest_done", false):
		start_node = "after_quest"
	elif _has_required_item():
		InventoryManager.remove_item("paint_bucket")
		GameState.flags["landlord_quest_done"] = true
		start_node = "return_bucket"
	elif GameState.flags.get("landlord_quest_started", false):
		start_node = "remind_quest"
	ConversationWindow.start_dialogue(dialogue, start_node)


func _on_conversation_event(event_name: String):
	if event_name == "quest_accepted":
		EventBus.request_show_object.emit()
	if event_name == "notify_pamphlet_dorm":
		EventBus.item_picked_up.emit(dorm_pamphlet)
	if event_name == "show_pamphlet_dorm":
		EventBus.give_pamphlet.emit(dorm_pamphlet)
	if event_name == "emit_quest_done":
		print("emit_quest_done")
		EventBus.quest_completed.emit()
	

var dorm_pamphlet = {
	"name": "Dorm Pamphlet",
	"id": "dorm_pamphlet",
	"description": "Info about the dorms. Space to read more!",
	"icon": "res://assets/game/Objects/pamphlet.png",
	"is_pamphlet": true,
	"pamphlet_title": "Dorm Info",
	"pamphlet_content": "Welcome to your new home! Our student dorms offer a super cozy vibe and are the perfect place to make wonderful memories. There are two main dorms available: one is located right on campus, and the other is conveniently placed right next to a big supermarket where you can buy anything you need. To keep everyone safe, you’ll just need your campus card to get inside. Inside the dorms, you'll find fantastic shared spaces like a laundry room with very cheap machines (just tap your campus card!), lively party rooms, and even a small gym to stay active! Depending on your lifestyle, you can choose between a shared room or a private room, which comes with your very own kitchen, bathroom, and cozy living room. One small thing to keep in mind: there is no AC, so it can get quite warm during the summer when temperatures reach around 38 degrees, but there is a great heater to keep you perfectly warm and toasted in the winter! Best of all, the social life here is amazing. Whether it's meeting new friends, watching exciting football matches together, or just enjoying a relaxing drink, there's always a fun party happening that we know you're going to love!",
	"pamphlet_image": "res://assets/game/UI/pamphlet-dorms.jpg",
	"sfx" : "achievement"
}

var dialogue = {
	"meta": {
		"name": "Mr. Landlord"
	},
	"start": {
		"text": "*checks watch*",
		"choices": [],
		"next": "start2"
	},
	"start2": {
		"text": "Fünfzehn Minuten. Fifteen minutes late.",
		"choices": [],
		"next": "start3"
	},
	"start3": {
		"text": "You are Ray, ja?",
		"choices": [
			{"text": "It's May, actually. Sorry.", "next": "line2"},
		],
	},
	"line2": {
		"text": "...You are not Ray.",
		"choices": [],
		"next": "line3"
	},
	"line3": {
		"text": "Entschuldigung. That was not your fault.",
		"choices": [],
		"next": "line4"
	},
	"line4": {
		"text": "So. If you are not Ray, what brings you to the dorms?",
		"choices": [
			{"text": "A professor sent me here", "next": "line5"},
		],
	},
	"line5": {
		"text": "Ach so. You must be the one sent to help.",
		"choices": [],
		"next": "line6"
	},
	"line6": {
		"text": "An associate have misplaced a bucket of paint somewhere on the grounds.",
		"choices": [],
		"next": "line7"
	},
	"line7": {
		"text": "Find it, and I will tell you everything about student accommodation here.",
		"choices": [],
		"next": "line7a"
	},
	"line7a": {
		"text": "Alles klar?",
		"choices": [
			{"text": "Sure, I'll look for it", "next": "line8", "set_flag": "landlord_quest_started"},
			{"text": "Wait, you don't have it yourself?", "next": "line9", "set_flag": "landlord_quest_started"},
		],
	},
	"line8": {
		"text": "It was left near Building 20. Certain people were supposed to collect it.",
		"choices": [],
		"next": "line8a"
	},
	"line8a": {
		"text": "They did not.",
		"choices": [
			{"text": "Where is Building 20?", "next": "line8b"},
		],
	},
	"line8b": {
		"text": "Campus plan is available online.",
		"choices": [],
		"next": "line8c"
	},
	"line8c": {
		"text": "Grey bucket. Red paint. Do not open it.",
		"choices": [],
		"event": "quest_accepted",
		"next": ""
	},
	"line9": {
		"text": "Some people I work with were supposed to handle it.",
		"choices": [],
		"next": "line9a"
	},
	"line9a": {
		"text": "They did not.",
		"choices": [],
		"next": "line9b"
	},
	"line9b": {
		"text": "It is important that it comes back unopened. You understand.",
		"choices": [
			{"text": "...What's in it?", "next": "line9c"},
		],
	},
	"line9c": {
		"text": "Paint.",
		"choices": [],
		"next": "line9d"
	},
	"line9d": {
		"text": "Grey bucket. Building 20. Danke.",
		"choices": [],
		"event": "quest_accepted",
		"next": ""
	},

	# ── Reminder ────────────────────────────────────────────────────

	"remind_quest": {
		"text": "Und? The bucket.",
		"choices": [
			{"text": "Still looking", "next": "remind_a"},
			{"text": "I can't find Building 20", "next": "remind_b"},
		],
	},
	"remind_a": {
		"text": "It needs to come back today. This is not a flexible situation.",
		"choices": [],
		"next": "remind_a2"
	},
	"remind_a2": {
		"text": "Grey bucket. Do not open it.",
		"choices": [],
		"next": ""
	},
	"remind_b": {
		"text": "Orange roof. Biggest building.",
		"choices": [],
		"next": "remind_b2"
	},
	"remind_b2": {
		"text": "Find it quickly. Some people are already asking questions.",
		"choices": [],
		"next": ""
	},

	# ── Bucket found ────────────────────────────────────────────────────

	"return_bucket": {
		"text": "You found it. Wunderbar.",
		"choices": [],
		"next": "return_bucket2"
	},
	"return_bucket2": {
		"text": "Good. A deal is a deal.",
		"choices": [],
		"next": "return_bucket3"
	},
	"return_bucket3": {
		"text": "For official accommodation, you want the Studentenwerk. They manage the dorms here.",
		"choices": [],
		"next": "return_bucket4"
	},
	"return_bucket4": {
		"text": "Apply online. Cheaper than private rental and the process is straightforward.",
		"choices": [],
		"next": "return_bucket5"
	},
	"return_bucket5": {
		"text": "If the dorms are full, use WG-Gesucht. That is where everyone looks for shared flats.",
		"choices": [],
		"next": "return_bucket6"
	},
	"return_bucket6": {
		"text": "Aschaffenburg is not Munich. Rent here is still the yellow from the egg. For now, anyway.",
		"choices": [
			{"text": "The yellow from the...?", "next": "return_bucket6a"},
		]
	},
	"return_bucket6a": {
		"text": "Ah, and before I forget, here.",
		"choices": [],
		"next": "return_bucket7"
	},
	"return_bucket7": {
		"text": "Take this pamphlet. Everything is in there.",
		"choices": [],
		"next": "event1"
	},
	"event1": {
		"name": "",
		"text": "",
		"choices": [],
		"event": "notify_pamphlet_dorm",
		"next": "event2"
	},
	"event2": {
		"name": "",
		"text": "",
		"choices": [],
		"event": "show_pamphlet_dorm",
		"next": "return_bucket8"
	},
	"return_bucket8": {
		"text": "And my apologies on the Ray business.",
		"choices": [
			{"text": "No, that's alright", "next": "return_bucket8a"},
		],
	},
	"return_bucket8a": {
		"text": "*nods approvingly*",
		"choices": [],
		"next": "return_bucket9"
	},
	"return_bucket9": {
		"text": "Good luck, May.",
		"choices": [],
		"event": "emit_quest_done",
		"next": ""
	},

	# ── After quest done ─────────────────────────────────────────────

	"after_quest": {
		"text": "Everything good?",
		"choices": [
			{"text": "Yes!", "next": "after_a"},
			{"text": "It's a lot to take in.", "next": "after_b"},
		],
	},
	"after_a": {
		"text": "Good. Come back if you have questions.",
		"choices": [],
		"next": ""
	},
	"after_b": {
		"text": "Do not fear. Give it a year. Versprochen.",
		"choices": [],
		"next": ""
	},
}
