extends NPC

func _ready() -> void:
	EventBus.call_function_in_conversation.connect(_on_conversation_event)
	$AnimatedSprite2D.play("npc_left")
	check_item_enabled = true
	required_item_id = "meal"

func _interact() -> void:
	var start_node: String = "start"

	if GameState.flags.get("mensa_meal_paid", false):
		start_node = "after_quest"
	elif _has_required_item():
		#InventoryManager.remove_item("meal")
		GameState.flags["mensa_meal_paid"] = true
		start_node = "pay_for_meal"
	else:
		start_node = "no_meal"

	ConversationWindow.start_dialogue(dialogue, start_node)

func _on_conversation_event(event_name: String):
	if event_name == "emit_quest_done":
		print("emit_quest_done")
		EventBus.quest_completed.emit()

var dialogue = {
	"meta": {
		"name": "Friendly Talking Cat"
	},

	# ── Player approaches without a meal ────────────────────────────

	"no_meal": {
		"text": "Hallo! Welcome to the register counter. Oh, it looks like your tray is empty.",
		"choices": [],
		"next": "no_meal_hint"
	},
	"no_meal_hint": {
		
		"text": "You need to head over to the food line and get a meal from the Lunch Lady first.",
		"choices": [],
		"next": "no_meal_hint-1"
	},
	"no_meal_hint-1": {
		
		"text": "Come back to see me once you have your plate!",
		"choices": [],
		"next": ""
	},

	# ── Player has a meal (Triggers Transaction) ───────────────────

	"pay_for_meal": {
		
		"text": "Hallo! Ready to checkout? Let me look at your tray...",
		"choices": [],
		"next": "pay_for_meal_perfect"
	},
	"pay_for_meal_perfect": {
		
		"text": "Perfect!",
		"choices": [],
		"next": "pay_for_meal_2"
	},
	"pay_for_meal_2": {
		
		"text": "Normally, that will be 4 Euros here in the Mensa.",
		"choices": [],
		"next": "pay_for_meal_2a"
	},
	"pay_for_meal_2a": {
		
		"text": "It's free for today, however. Lucky you!",
		"choices": [],
		"next": "pay_for_meal_2b"
	},
	"pay_for_meal_2b": {
		
		"text": "Just tap your student Campus Card on the reader right here to confirm.",
		"choices": [],
		"next": "pay_for_meal_2c"
	},
	"pay_for_meal_2c": {
		
		"text": "Don't worry! We won't take out any credits from your card.",
		"choices": [],
		"next": "pay_for_meal_2d"
	},
	"pay_for_meal_2d": {
		
		"text": "It's simply for narrative purposes, tee hee~",
		"choices": [
			{"text": "*nods and taps card*", "next": "pay_for_meal_3"}
		]
	},
	"pay_for_meal_3": {
		"text": "Beep Beep Boop Beep...",
		"choices": [],
		"next": "pay_for_meal_3a"
	},
	"pay_for_meal_3a": {
		"text": "Boop Boop Beep Boop...",
		"choices": [],
		"next": "pay_for_meal_4"
	},
	"pay_for_meal_4": {
		"text": "All set!",
		"choices": [],
		"next": "pay_for_meal_finish"
	},
	"pay_for_meal_finish": {
		"text": "Guten Appetit!",
		"choices": [],
		"next": ""
	},

	# ── After paying ─────────────────────────────────────────────────

	"after_quest": {
		"text": "Guten Appetit! Enjoy your lunch!",
		"choices": [],
		"next": ""
	}
}
