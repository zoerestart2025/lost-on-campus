extends Area2D

@onready var shader_overlay: ColorRect = $"../CanvasLayer/IrisWipe"
@onready var professor: Node2D = $"../Npc/ProfessorMensa"
var used: bool = false


func _ready() -> void:
	EventBus.call_function_in_conversation.connect(on_call_function_in_conversation)
	shader_overlay.visible = false
	# Stops collision and interact from running on Professor character while not visible
	professor.hide()
	professor.process_mode = Node.PROCESS_MODE_DISABLED

func on_call_function_in_conversation(event_name: String):
	if event_name == "yipiee":
		SoundManager.play_sfx_yipiee()

func _on_body_entered(body: Node2D) -> void:
	print("body entered: ", body.name)
	if not body is Player:
		return
	if used:
		return
	#if not GameState.flags.get("lunch_lady_quest_done", false):
		#return
	if GameState.flags.get("Eating", false):
		return
	
	if not InventoryManager.has_item_id("meal"):
		print("meal is not in Inventory")
		return
	
	if not GameState.flags.get("mensa_meal_paid", false):
		print("means_meal_paid is not in flags")
		return
	used = true
	GameState.flags["Eating"] = true
	_play_iris_wipe()

func _play_iris_wipe() -> void:
	# Freeze player
	GameState.is_busy = true
	get_tree().paused = false  
	var player = get_tree().current_scene.find_child("Player", true, false)
	if player:
		player.process_mode = Node.PROCESS_MODE_DISABLED

	
	shader_overlay.visible = true
	var mat: ShaderMaterial = shader_overlay.material

	# Iris closes
	var tween = create_tween()
	tween.tween_method(
		func(val): mat.set_shader_parameter("radius", val),
		 1.5, 0.0, 1.8  
	)
	await tween.finished

	await get_tree().create_timer(1).timeout
	
	 # Show professor while screen is still black
	professor.visible = true
	professor.process_mode = Node.PROCESS_MODE_INHERIT

	# Iris opens
	var tween2 = create_tween()
	tween2.tween_method(
		func(val): mat.set_shader_parameter("radius", val),
		0.0, 1.5, 1.8 
	)
	await tween2.finished

	shader_overlay.visible = false

	# Now dialogue plays on the visible scene
	ConversationWindow.start_dialogue(may_dialogue, "start")
	await _wait_for_dialogue()
	
	 # Unfreeze player
	if player:
		player.process_mode = Node.PROCESS_MODE_INHERIT
	GameState.is_busy = false

	if InventoryManager.has_item_id("meal"):
		InventoryManager.remove_item("meal")

	queue_free()

func _wait_for_dialogue() -> void:
	await get_tree().process_frame
	while ConversationWindow.is_open:
		await get_tree().process_frame


var may_dialogue = {
	"meta":{
		"name": "May"
	},
	"start": {
		"text": "...That was actually tasty.",
		"event": "yipiee",
		"choices": [],
		"next": "line2"
	},
	"line2": {
		"text": "I don't know what I was expecting but it wasn't half bad.",
		"choices": [],
		"next": "line3"
	},
	
	"line3": {
		"text": "...",
		"choices": [],
		"next": "line4"
	},
	"line4": {
		"text": "Wait. Who is that?",
		"choices": [],
		"next": "line5"
	},
	"line5": {
		"text": "Should I go talk to her?",
		"choices": [],
	},
	
}
