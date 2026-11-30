extends CanvasLayer

@onready var panel: Panel = %Panel
@onready var name_label: Label = %NameLabel
@onready var text_label: Label = %TextLabel
@onready var choices_container: VBoxContainer = %VBoxContainer
@onready var continue_icon = %ContinueIcon
@onready var anim = %AnimationPlayer

var current_choices: Array = []
var selected_index: int = 0
var pending_event: String = ""
var is_open: bool = false
var can_open = true

var dialogue_data: Dictionary = {}
var pamphlet_data:Dictionary = {}
var current_node: String = ""
var pending_next_node = null
var waiting_for_choices: bool = false

func _ready():
	continue_icon.hide()
	hide()

func start_dialogue(data: Dictionary, start_node: String):
	dialogue_data = data
	_go_to_node(start_node)

func _clear_choices():
	for child in choices_container.get_children():
		child.queue_free()


func close_message():
	is_open = false
	current_choices.clear()
	selected_index = 0
	_clear_choices()
	hide()
	
	# Any events related to NPCs will run only after message is closed
	# give_pamphlet, for example, will run after ending current convo 



# DIALOGUE NODE MANAGER
func _go_to_node(node_name: String):
	print("SWITCHING TO NODE:", node_name)

	if not dialogue_data.has(node_name):
		print("Node not found:", node_name)
		close_message()
		return

	current_node = node_name
	var node = dialogue_data[node_name]
	
	# Helps NPC keep memory
	if node.has("set_flag"):
		GameState.flags[node["set_flag"]] = true
		print("Set flag: ", node.get("set_flag"))
	
	## Keeps pamphlet giving action right after dialogue 
	#if node.has("give_pamphlet"):
		#pamphlet_data = node["give_pamphlet"]
		#GameState.flags["hand over the pamphlet good sir!!!"] = true

	if node.has("sfx"):
		var sfx_name = node["sfx"]
		SoundManager.play_sfx_in_dialogue(sfx_name)
		
	if node.has("event"):
		pending_event = node["event"]


	can_open = false
	await get_tree().create_timer(0.2).timeout
	can_open = true

	# UPDATE UI TEXT ONLY
	name_label.text = dialogue_data.get("meta", {}).get("name", "Unknown")
	#name_label.text = node.get("name", "Unknown") # allow to change the name in the label every tine when a node changes
	text_label.text = node.get("text", "")

	current_choices = node.get("choices", [])
	selected_index = 0

	_clear_choices()
	
	# Shows down arrow to indicate 'continue'
	var has_choices: bool = current_choices.size() > 0
	var has_next: bool = node.has("next")

	if has_choices or has_next:
		continue_icon.show()
		anim.play("blink")
	else:
		continue_icon.hide()
		anim.stop()

	# Signals to the whole script that message window is now on screen
	is_open = true
	# if text is empty, especially for calling functions during conversation, do not call show()
	if text_label.text == "":
		panel.hide()
	else:
		panel.show()
	
	show()

	if pending_event != "":
				EventBus.call_function_in_conversation.emit(pending_event)
				pending_event = ""  # reset 


	# Dialogue will continue on to next line if there are no choices
	pending_next_node = node.get("next", null)
	
	# If dialogue has choices, don't build buttons yet, only set the waiting flag as true
	# We do this because we want the buttons to show after the player presses talk
	if current_choices.size() > 0:
		waiting_for_choices = true  


# BUILD UI BUTTONS
func _build_choice_buttons():
	for choice in current_choices:
		var btn = Button.new()
		btn.text = _wrap_text(choice["text"], 30)
		btn.focus_mode = Control.FOCUS_NONE

		# Overrides the Theme property in Inspector and ensures font size is 14
		var t = Theme.new()
		t.set_font_size("font_size", "Button", 14)
		btn.theme = t

		btn.add_theme_stylebox_override("normal", _make_style(false))
		btn.add_theme_stylebox_override("hover", _make_style(true))
		btn.add_theme_stylebox_override("pressed", _make_style(true))
		btn.add_theme_stylebox_override("focus", _make_style(false))

		var captured_choice = choice
		btn.pressed.connect(func():
			if captured_choice.has("next"):
				_go_to_node(captured_choice["next"])
			else:
				close_message()
		)
		choices_container.add_child(btn)


# BUTTON STYLE
func _make_style(highlighted: bool) -> StyleBoxFlat:
	var style = StyleBoxFlat.new()
	style.bg_color = Color("#002a4a") if highlighted else Color("#00162a")
	style.border_color = Color("#7e5f00")
	
	style.border_width_top = 2
	style.border_width_bottom = 2
	style.border_width_left = 2
	style.border_width_right = 2
	
	style.content_margin_left = 12
	style.content_margin_right = 12
	style.content_margin_top = 6
	style.content_margin_bottom = 6
	
	style.corner_radius_top_left = 4
	style.corner_radius_top_right = 4
	style.corner_radius_bottom_left = 4
	style.corner_radius_bottom_right = 4
	
	return style


# In case we have long text for choices, this will insert a second line after 30 characters
func _wrap_text(text: String, max_chars: int = 30) -> String:
	if text.length() <= max_chars:
		return text
		
	# Find last space before limit to avoid mid-word break
	var cut = text.rfind(" ", max_chars)
	if cut == -1:
		cut = max_chars
		
	return text.substr(0, cut) + "\n" + text.substr(cut + 1) # +1 so leading space is not included in new line


# KEYBOARD INPUTS
func _unhandled_input(event: InputEvent) -> void:
	if not is_open:
		return
	
	if not visible:
		return
	
	# Allow talk even when no choices exist
	if current_choices.size() > 0:
		_update_choice_highlight()
	
	if event.is_action_pressed("select_down") and current_choices.size() > 0:
		selected_index = (selected_index + 1) % current_choices.size()
		print("Selected:", selected_index)
	
	if event.is_action_pressed("select_up") and current_choices.size() > 0:
		selected_index = (selected_index - 1 + current_choices.size()) % current_choices.size()
		print("Selected:", selected_index)
	
	if event.is_action_pressed("talk"):
		# Dont let "talk" go to the other functions, and scripts in the autoload is on the high prioirty. 
		get_viewport().set_input_as_handled() 
		
		# If we're waiting to reveal choices, build them buttons now
		if waiting_for_choices:
			waiting_for_choices = false
			_build_choice_buttons()
			await get_tree().process_frame
			_update_choice_highlight()
			return
		
		# If choices exist then select an option
		if current_choices.size() > 0:
			_select_current_choice()
			return
		
		# If no choices, advance dialogue manually
		if pending_next_node != null:
			_go_to_node(pending_next_node)
			return
		
		## Pamphlet logic is specifically here because we want the relevant dialogue to finish first before pamphlet is given
		## So this is after dialogue with choices already finished
		#if GameState.flags.get("hand over the pamphlet good sir!!!", false) and not GameState.flags.get(pamphlet_data["id"] + "_given", false):
			#GameState.flags[pamphlet_data["id"] + "_given"] = true
			#EventBus.give_pamphlet.emit(pamphlet_data)
		
		# Otherwise, end dialogue
		close_message()


func _update_choice_highlight():
	for i in range(choices_container.get_child_count()):
		var btn = choices_container.get_child(i)
		btn.add_theme_stylebox_override("normal", _make_style(i == selected_index))


# SELECT CURRENT OPTION
func _select_current_choice():
	print("SELECT CALLED")
	
	if current_choices.is_empty():
		close_message()
		return

	var choice = current_choices[selected_index]
	
	# This saves what kind of interaction the NPC has had with the player
	# Simulates NPC memory
	if choice.has("set_flag"):
		GameState.flags[choice["set_flag"]] = true
		print(choice["set_flag"])

	if choice.has("next"):
		_go_to_node(choice["next"])
	else:
		close_message()
