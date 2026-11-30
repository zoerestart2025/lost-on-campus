extends NPC

func _ready() -> void:
	$AnimatedSprite2D.play("npc_front")
	check_item_enabled = true
	required_item_id = "spatula"

func _interact() -> void:
	var start_node: String = "start"

	if GameState.flags.get("daniel_quest_done", false):
		start_node = "after_quest"
	elif _has_required_item():
		InventoryManager.remove_item("spatula")
		GameState.flags["daniel_quest_done"] = true
		start_node = "return_spatula"
	elif GameState.flags.get("spatula_quest_started", false):
		start_node = "spatula_missing_reminder"
	elif GameState.flags.get("tray_grabbed", false):
		GameState.flags["spatula_quest_started"] = true
		start_node = "has_tray"
	elif GameState.flags.get("daniel_quest_started", false):
		start_node = "remind_tray"

	ConversationWindow.start_dialogue(dialogue, start_node)

var dialogue = {
	"meta": {
		"name": "Daniel"
	},

	# ── First meeting ───────────────────────────────────────────────

	"start": {
		"text": "Daniel: Guten Tag! Was wollen Sie heute essen?",
		"choices": [],
		"next": "line2"
	},
	"line2": {
		"text": "May: Uuuuh… Montag?",
		"choices": [],
		"next": "line3"
	},
	"line3": {
		"text": "Daniel: (stares) ...What would little lady like to eat?",
		"choices": [],
		"next": "line4"
	},
	"line4": {
		"text": "May: Oh! Right, sorry. I would like—",
		"choices": [],
		"next": "line5"
	},
	"line5": {
		"text": "Daniel: Stop. You have no tray.",
		"choices": [
			{"text": "Do I need a tray?", "next": "line6a"},
			{"text": "Oh no, where do I get one?", "next": "line6b"}
		]
	},
	"line6a": {
		"text": "May: Do I need a tray?\nDaniel: Yes. Always tray. This is Mensa, not a food truck.",
		"choices": [],
		"next": "line7"
	},
	"line6b": {
		"text": "May: Oh no, where do I get one?\nDaniel: I explain. But first — you are new, yes?",
		"choices": [],
		"next": "line7"
	},
	"line7": {
		"text": "May: Yeah, pretty new. I have no idea how any of this works.",
		"choices": [],
		"next": "line8"
	},
	"line8": {
		"text": "Daniel: No problem. Daniel explains everything. Step one — look at menu near entrance or on university website. Decide what you want. Step two — grab tray and utensils from the tray place. Step three — come back and tell Daniel. Step four — go to colleague at computer, pay with campus card. Simple, yes?",
		"choices": [
			{"text": "Yes, got it! Be right back.", "next": "line9a"},
			{"text": "Wait, what's a campus card?", "next": "line9b"}
		]
	},
	"line9a": {
		"text": "May: Yes, got it! Be right back.\nDaniel: Good. Daniel will be here.",
		"choices": [],
		"next": ""
	},
	"line9b": {
		"text": "May: Wait, what's a campus card?\nDaniel: (sighs deeply) It is like debit card but for university. You get at enrolment. Go talk to students — they explain better. Then come back with tray.",
		"choices": [],
		"next": ""
	},

	# ── Player comes back without tray ──────────────────────────────

	"remind_tray": {
		"text": "Daniel: (points firmly at the tray area) Tray. First.",
		"choices": [],
		"next": ""
	},

	# ── Player returns with tray ────────────────────────────────────

	"has_tray": {
		"text": "May: Ok! Tray acquired. I'm ready.",
		"choices": [],
		"next": "has_tray2"
	},
	"has_tray2": {
		"text": "Daniel: Good girl. Now — what does little lady want to eat today?",
		"choices": [],
		"next": "has_tray3"
	},
	"has_tray3": {
		"text": "May: I'll have the chicken with fries please!",
		"choices": [],
		"next": "has_tray4"
	},
	"has_tray4": {
		"text": "Daniel: Excellent choice. One moment please.",
		"choices": [],
		"next": "spatula_missing"
	},
	"spatula_missing": {
		"text": "Daniel: (frantically searching) ...Nein. NEIN. Mein Spachtel!!",
		"choices": [],
		"next": "spatula_missing2"
	},
	"spatula_missing2": {
		"text": "May: I'm sorry — your what?",
		"choices": [],
		"next": "spatula_missing3"
	},
	"spatula_missing3": {
		"text": "Daniel: My spatula! Is gone! Without spatula, Daniel cannot cook. Is regulation. Also personal principle.",
		"choices": [],
		"next": "spatula_missing4"
	},
	"spatula_missing4": {
		"text": "May: That's… a very specific problem. Can I help somehow?",
		"choices": [],
		"next": "spatula_missing5"
	},
	"spatula_missing5": {
		"text": "Daniel: Yes. Please find spatula. It is not just any spatula — is family heirloom. My grandmother cook with it. Her grandmother cook with it. Is very important.",
		"choices": [
			{"text": "I'll find it, don't worry.", "next": "spatula_missing6"},
			{"text": "A family heirloom spatula… really?", "next": "spatula_missing6b"}
		]
	},
	"spatula_missing6": {
		"text": "May: I'll find it, don't worry. Where did you last see it?\nDaniel: Was cleaning dishes… then I go outside for fresh air, spatula in hand as always… maybe it fall outside by bushes.",
		"choices": [],
		"next": "spatula_missing7"
	},
	"spatula_missing6b": {
		"text": "May: A family heirloom spatula… really?\nDaniel: You think this is funny? My grandmother cry if she knew. Go find it please.",
		"choices": [],
		"next": "spatula_missing7"
	},
	"spatula_missing7": {
		"text": "May: Outside by the bushes. Got it. (I came here for lunch and now I'm on a spatula rescue mission.)",
		"choices": [],
		"next": ""
	},

	# ── Player returns without spatula ──────────────────────────────

	"spatula_missing_reminder": {
		"text": "Daniel: (stares with big sad eyes) ...You find spatula?",
		"choices": [
			{"text": "Still looking!", "next": "spatula_reminder_a"},
			{"text": "Where did you say it might be?", "next": "spatula_reminder_b"}
		]
	},
	"spatula_reminder_a": {
		"text": "Daniel: Ok. Daniel trusts you. Please hurry.",
		"choices": [],
		"next": ""
	},
	"spatula_reminder_b": {
		"text": "Daniel: Outside. By bushes. Near back door. Look carefully — spatula is silver, wooden handle, very beautiful.",
		"choices": [],
		"next": ""
	},

	# ── Player returns with spatula ─────────────────────────────────

	"return_spatula": {
		"text": "May: Excuse me, I found your… uhh…",
		"choices": [],
		"next": "return_spatula2"
	},
	"return_spatula2": {
		"text": "Daniel: (gasps) SPACHTEL! You found it! Oh, thank you, thank you. My name is Daniel by the way.",
		"choices": [],
		"next": "return_spatula3"
	},
	"return_spatula3": {
		"text": "May: Nice to meet you Daniel. It was by the bushes, just like you said.",
		"choices": [],
		"next": "return_spatula4"
	},
	"return_spatula4": {
		"text": "Daniel: (kisses the spatula) Welcome home. (looks up) Sorry. Emotional moment. Now — Daniel cooks your chicken.",
		"choices": [],
		"next": "return_spatula5"
	},
	"return_spatula5": {
		"text": "Daniel: Here you go. Chicken with fries, extra portion because you are hero of the day. Have wonderful day!",
		"choices": [],
		"next": "return_spatula6"
	},
	"return_spatula6": {
		"text": "May: Thanks Daniel! (That was chaotic but honestly kind of wholesome.) See you around!",
		"choices": [],
		"next": ""
	},

	# ── After quest fully done ───────────────────────────────────────

	"after_quest": {
		"text": "Daniel: Ah, the spatula hero returns! You want more chicken?",
		"choices": [
			{"text": "Yes please!", "next": "after_quest_yes"},
			{"text": "Not right now, just saying hi.", "next": "after_quest_no"}
		]
	},
	"after_quest_yes": {
		"text": "Daniel: Haha, good answer. Daniel likes you. Here, eat well!",
		"choices": [],
		"next": ""
	},
	"after_quest_no": {
		"text": "Daniel: Ah, ok ok. You come back when hungry. Daniel will be here. Always.",
		"choices": [],
		"next": ""
	},
}
