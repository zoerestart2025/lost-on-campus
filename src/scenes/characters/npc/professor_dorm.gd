extends NPC

func _ready() -> void:
	EventBus.call_function_in_conversation.connect(_on_conversation_event)
	$AnimatedSprite2D.play("npc_front")
	check_item_enabled = false

func _interact() -> void:
	var start_node: String = "start"

	if GameState.flags.get("game_completed", false):
		start_node = "after_quest"
	elif GameState.flags.get("one_last_look_around", false):
		start_node = "line10"

	ConversationWindow.start_dialogue(dialogue, start_node)

func _on_conversation_event(event_name: String):
	if event_name == "request_spawn_portal":
		EventBus.request_spawn_portal.emit()

var dialogue = {
	"meta": {
		"name": "The Professor"
	},

	# ── Final scene ──────────────────────────────────────────────────

	"start": {
		"text": "Hello, May. You've done well.",
		"choices": [
			{"text": "Prof! I was looking for you", "next": "line2"},
		],
	},
	"line2": {
		"text": "Yes, and I can feel that you have learned a lot in the short time you were here.",
		"choices": [],
		"next": "line3"
	},
	"line3": {
		"text": "You've completed the Mensa, the dorms, the people. You're ready to go back.",
		"choices": [
			{"text": "Already? I actually kind of like it here...", "next": "line4"},
		],
	},
	"line4": {
		"text": "I'm glad to hear that.",
		"choices": [],
		"next": "line5"
	},
	"line5": {
		"text": "But why experience university life virtually when you can experience it for real?",
		"choices": [
			{"text": "...That's a good point.", "next": "line6a"},
		]
	},
	"line6a": {
		"text": "Everything you experienced here reflects the real THAB.",
		"choices": [],
		"next": "line6b"
	},
	"line6b": {
		"text": "Now it's time for the real version.",
		"choices": [],
		"next": "line10"
	},
	"line10": {
		"text": "Are you ready to go back home?",
		"choices": [
			{"text": "Ready. Let's go.", "next": "line11a"},
			{"text": "One last look around.", "next": "line11b"}
		]
	},
	"line11a": {
		"text": "Goodbye May. Good luck to you in the real world.",
		"choices": [],
		"set_flag": "professor_dorm_done",
		"next": "ending",
	},
	"line11b": {
		"text": "Take your time. It can be a lot to process all that has happened.",
		"choices": [],
		"set_flag": "one_last_look_around",
		"next": ""
	},
	"ending": {
		"text": "",
		"choices": [],
		"next": "",
		"set_flag": "game_completed",
		"sfx": "portal",
		"event": "request_spawn_portal"
	},

	# ── After ending (shouldn't normally trigger) ────────────────────

	"after_quest": {
		"text": "You're still here? The portal is open, May.",
		"choices": [],
		"next": ""
	},
}
