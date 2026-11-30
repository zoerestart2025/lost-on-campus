extends NPC

func _ready() -> void:
	$AnimatedSprite2D.play("npc_front")
	check_item_enabled = true
	required_item_id = "spatula"
	EventBus.call_function_in_conversation.connect(_on_conversation_event)

func _interact() -> void:
	var start_node: String = "start"


	if GameState.flags.get("professor_mensa_completed", false):
		start_node = "after_talking_to_professor"
	elif GameState.flags.get("lunch_lady_quest_done", false):
		start_node = "after_quest"
	elif GameState.flags.get("spatula", false):
		start_node = "spatula_returned"
		InventoryManager.remove_item(required_item_id)
		GameState.flags["lunch_lady_quest_done"] = true
	elif GameState.flags.get("spatula_quest_accepted", false):
		start_node = "waiting_spatula"
	elif GameState.flags.get("food_tray", false):
		start_node = "food_choice"	

	ConversationWindow.start_dialogue(dialogue, start_node)


func _on_conversation_event(event_name: String):
	if event_name == "accepted_quest":
		EventBus.request_show_object.emit()
		return
	if event_name == "notify_pamphlet_mensa":
		EventBus.item_picked_up.emit(mensa_pamphlet)
		return
	
	if event_name == "show_pamphlet_mensa":
		EventBus.give_pamphlet.emit(mensa_pamphlet)
	if event_name == "get_meal":
		EventBus.item_picked_up.emit(meal)
	if event_name == "emit_quest_done":
		EventBus.quest_completed.emit()


var mensa_pamphlet = {
	"name": "Mensa Pamphlet",
	"id": "mensa_pamphlet",
	"description": "Info about the Mensa. Space to read more!",
	"icon": "res://assets/game/Objects/pamphlet.png",
	"is_pamphlet": true,
	"pamphlet_title": "Mensa Info",
	"pamphlet_content": "Welcome to the Mensa, the wonderful campus canteen! Here, you’ll find so many delicious options to choose from every day, including vegan and vegetarian meals, desserts, and even beer! A meal costs around 4-6 euros. While you can pay with cash, it’s much better to use your student card, as paying with cash will cost you a lil' bit extra. It’s a self-service spot, so please remember to collect your own utensils and tray when you grab your food. The Mensa is a great place to connect with your classmates and Professors alike!",
	"pamphlet_image": "res://assets/game/UI/pamphlet-mensa.jpg",
	"sfx" : "achievement"
}

var meal = {
	"name": "Meal",
	"id": "meal",
	"description": "Looks so delicious!",
	"icon": "res://assets/game/Objects/meal.png",
	"is_pamphlet": false,
	"sfx" : "common"
}

var dialogue = {
	"meta": {
		"name": "Giant Lunch Man"
	},
	"start": {
		"text": "Guten Tag.",
		"choices": [],
		"next": "line2"
	},
	"line2": {
		"text": "Was wollen Sie heute essen?",
		"choices": [
			{"text": "Uhhh... Montag?", "next": "line3"},
		],
	},
	"line3": {
		"text": "Ach, so.",
		"choices": [],
		"next": "line4"
	},
	"line4": {
		"text": "What would the lady like to eat?",
		"choices": [
			{"text": "Oh! Right, sorry. I would like som-", "next": "line5"},
		],
	},
	"line5": {
		"text": "Just one moment.",
		"choices": [],
		"next": "line6"
	},
	"line6": {
		"text": "You need tray, yes? To put food on.",
		"choices": [],
		"next": "line7"
	},
	"line7": {
		"text": "There is one to right side of you. It is brown.",
		"choices": [
			{"text": "Ok, danke!", "next": "line8"},
		],
	},
	"line8": {
		"text": "Bitte.",
		"choices": [],
	},
	
# -- Tray picked up -------------------------------------------------------

	"food_choice": {
		"text": "Now you have tray, yes?",
		"choices": [],
		"next": "food_choice2"
	},
	"food_choice2": {
		"text": "Do not worry about card money, today is free for young May.",
		"choices": [
			{"text": "Oh, you know my name, too....", "next": "food_choice3"},
		],
	},
	"food_choice3": {
		"text": "Yes, of course. Why would I not?",
		"choices": [],
		"next": "food_choice4"
	},
	"food_choice4": {
		"text": "Zo,",
		"choices": [],
		"next": "food_choice5"
	},
	"food_choice5": {
		"text": "Today, we have pasta, schnitzel, or vegetarian.",
		"choices": [
			{"text": "Ohhh, I'll have the pasta!", "next": "spatula_problem"},
			{"text": "Schnitzel, please.", "next": "spatula_problem"},
			{"text": "Veggie option for me.", "next": "spatula_problem"}
		]
	},
	"spatula_problem": {
		"text": "Sehr gut. Now...",
		"choices": [],
		"next": "spatula_problem2"
	},
	"spatula_problem2": {
		"text": "Oh nein!",
		"choices": [],
		"next": "spatula_problem3"
	},
	"spatula_problem3": {
		"text": "Mein Spachtel...",
		"choices": [
			{"text": "Is everything alright?", "next": "spatula_problem4"},
		],
	},
	"spatula_problem4": {
		"text": "I have lost my favorite spatula.",
		"choices": [],
		"next": "spatula_problem5"
	},
	"spatula_problem5": {
		"text": "Food is not served without my spatula.",
		"choices": [],
		"next": "spatula_problem6"
	},
	"spatula_problem6": {
		"text": "We are bound by law in this world.",
		"choices": [
			{"text": "In this world...?", "next": "spatula_quest"},
		]
	},
	"spatula_quest": {
		"text": "You can help me find this spatula?",
		"choices": [
			{"text": "I guess I can try?", "next": "spatula_accept", "set_flag": "spatula_quest_accepted"},
			{"text": "I'm not even sure I know where to start looking for it.", "next": "spatula_persuade"}
		]
	},
	"spatula_accept": {
		"text": "I go out earlier for fresh air.",
		"choices": [],
		"next": "spatula_accept2",
	},
	"spatula_accept2": {
		"text": "Maybe spatula is outside.",
		"choices": [],
		"next": "spatula_accept3",
	},
	"spatula_accept3": {
		"text": "Danke, young May.",
		"event": "accepted_quest",
		"choices": []
	},
	"spatula_persuade": {
		"text": "I wash dishes earlier for the clean dishes.",
		"choices": [],
		"next": "spatula_persuade2",
	},
	"spatula_persuade2": {
		"text": "Then I step out back for the fresh air.",
		"choices": [],
		"next": "spatula_persuade3",
	},
	"spatula_persuade3": {
		"text": "It is maybe there out back.",
		"choices": [],
		"next": "spatula_persuade4",
	},
	"spatula_persuade4": {
		"text": "I will get it, but counter must never be unattended. You will help me, yes?",
		"choices": [
			{"text": "Alright, I'll take a look out back.", "next": "spatula_accept3", "set_flag": "spatula_quest_accepted", "event": "accepted_quest"}
		]
	},
	
# -- Spatula quest accepted ------------------------------------------------------
	
	"waiting_spatula": {
		"text": "You found? Please, it is family heirloom.",
		"choices": []
	},
	
# -- Spatula found ------------------------------------------------------	
	
	"spatula_returned": {
		"text": "You found it! Oh, how happy I am!",
		"choices": [],
		"next": "spatula_returned2"
	},
	"spatula_returned2": {
		"text": "Here's your food, on the house!",
		"choices": [
			{"text": "But earlier you said it was free today anyway?", "next": "give_mensa_pamphlet"},
		],
		"set_flag": "lunch_lady_quest_done"
	},
	"give_mensa_pamphlet": {
		"text": "And here's a pamphlet about the Mensa. It is useful for student life!",
		"choices": [],
		"next": "event1",
	},
	"event1": {
		"event": "notify_pamphlet_mensa",
		"next": "event2"
	},
	"event2": {
		"event": "show_pamphlet_mensa",
		"next": "give_meal"
	},
	"give_meal": {
		"name": "Lunch Lady",
		"text": "Dont forget to take your meal!",
		"next": "event3"
	},
	"event3": {
		"event": "get_meal",
		"next": "send_to_dining_area"
	},
	"send_to_dining_area": {
		"text": "Now go find an empty spot in dining area, yes?",
		"choices": [],
		"next": "send_to_dining_area2"
	},
	"send_to_dining_area2": {
		"text": "There is one with no chair. Stand there. Maybe magic happens.",
		"choices": [],
		"event": "emit_quest_done"
	},
	
# -- Quest done ------------------------------------------------------	
	
	"after_quest": {
		"text": "Now go eat, before food is cold.",
		"choices": []
	},

# -- Talked to professor ------------------------------------------------------	

	"after_talking_to_professor": {
		"text": "Was delicious, yes?",
		"choices": []
	}
}
