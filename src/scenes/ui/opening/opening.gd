class_name Opening
extends CanvasLayer

# Reference to the text input field where the player types their answer
@onready var search_bar: LineEdit = %LineEdit
@onready var error_label: Label = %ErrorLabel

# Set this in the Inspector to point to the first scene of the game
@export_file("*.tscn") var target_scene_path: String



func _on_button_pressed() -> void:
	# This grabs whatever the player typed in the search bar
	var text = search_bar.text
	
	# Transition to next scene when player types in correctly
	if "th aschaffenburg" in text.to_lower() or "aschaffenburg uas" in text.to_lower() or "aschaffenburg" in text.to_lower() or "7" in text:
		get_tree().change_scene_to_file(target_scene_path)
	else:
		error_label.visible = true

func _on_line_edit_text_changed(_new_text: String) -> void:
	error_label.visible = false

# This function is connected to the LineEdit's "text_submitted" signal
# It fires automatically when the player presses Enter while typing
# This means pressing Enter does the exact same thing as clicking the button
# The _new_text parameter is intentionally ignored (thats why the underscore prefix)
# because _on_button_pressed() reads the text directly from search_bar anyway
func _on_line_edit_text_submitted(_new_text: String) -> void:
	_on_button_pressed()
