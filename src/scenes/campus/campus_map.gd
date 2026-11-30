extends Node2D

var professor_dorm = preload("uid://ccwn3gxrueifu")
#var spatula = preload("uid://eryr7mhq2520")
#const paint_bucket = preload("uid://n2a644ri6d7b")

#var portal = preload("uid://dylssfvkpoem0")
@onready var portal: Node2D = $Entrances/Portal
@onready var spatula: CollectableComponent = $Objects/Spatula
@onready var paint_bucket_2: CollectableComponent = $Objects/PaintBucket2

func _ready() -> void:
	EventBus.request_show_object.connect(on_request_show_object)
	EventBus.request_spawn_portal.connect(on_request_spawn_portal)
	spatula.visible = false
	spatula.process_mode = Node.PROCESS_MODE_DISABLED
	paint_bucket_2.visible = false
	paint_bucket_2.process_mode = Node.PROCESS_MODE_DISABLED
	portal.visible = false
	on_request_show_object() # For the spatula quest
	

	# If all quests were already done before arriving here, spawn now
	#GameState.flags["all_quests_done"] = true;
	if GameState.flags.get("all_quests_done", false):
		on_request_spawn_proffesor()

	await get_tree().process_frame
	SoundManager.ssbgm_fader.play("fade_out")
	await get_tree().create_timer(1).timeout

	_may_monologue()
	SoundManager.stop_slideshow_bgm()

func on_request_spawn_proffesor():
	print("on_request_spawn_proffesor was called")
	var new_professor = professor_dorm.instantiate()
	new_professor.global_position = Vector2(1400, 75)
	$Characters.add_child(new_professor)

func on_request_spawn_portal():
	print("on_request_spawn_portal was called")
	#var new_portal = portal.instantiate()
	#new_portal.global_position = Vector2(1450, 75)
	#$Entrances.add_child(portal)
	portal.visible = true

func on_request_show_object():
	print("on_request_show_object() has been called")
	if GameState.flags.get("spatula_quest_accepted", false) and not GameState.flags.get("shown_lunch_man_item", false):
		print("lunch_man_item is now visible")
		#var new_spatula = spatula.instantiate()
		#new_spatula.global_position = Vector2(1200,600)
		#$Objects.add_child(new_spatula)landlord_quest_started
		spatula.visible = true
		spatula.process_mode = Node.PROCESS_MODE_INHERIT
		GameState.flags["shown_lunch_man_item"] = true
	if GameState.flags.get("landlord_quest_started", false) and not GameState.flags.get("shown_landlord_item", false):
		print("landlord_item is now visible")
		#var new_paint_bucket = paint_bucket.instantiate()
		#new_paint_bucket.global_position = Vector2(200,650)
		#$Objects.add_child(new_paint_bucket)
		paint_bucket_2.visible = true
		paint_bucket_2.process_mode = Node.PROCESS_MODE_INHERIT
		GameState.flags["shown_landlord_item"] = true
		 

func _may_monologue():
	# A flag for this monologue is saved when it runs so the game remembers to run it only one time
	if not GameState.flags.get("may_intro_done", false):
		GameState.flags["may_intro_done"] = true
		ConversationWindow.start_dialogue(may_dialogue, "start")
		
	# Post-Leo quest new monologue
	elif GameState.flags.get("all_quests_done", false) and not GameState.flags.get("may_post_leo_monologue_done", false):
		GameState.flags["may_post_leo_monologue_done"] = true
		ConversationWindow.start_dialogue(may_dialogue, "post_leo")
	

var may_dialogue = {
	"meta": {
		"name": "May"
	},
	"start": {
		"text": "What... where am I?",
		"next": "line2"
	},
	"line2": {
		"text": "This looks like... a university campus?",
		"next": "line3"
	},
	"line3": {
		"text": "I need to find someone who can explain what's going on...",
	},
	"post_leo": {
		"text": "It seems I'm done with all the tasks the professor told me.",
		"next": "post_leo2"
	},
	"post_leo2": {
		"text": "I should go look for her around the campus."
	},
}
