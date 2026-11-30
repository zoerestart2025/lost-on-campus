extends CanvasLayer

@onready var menu: Panel = $Menu
@onready var confirmation: Panel = $Confirmation
@onready var setting: Panel = $Setting
@onready var resume_button: Button = %Resume
@onready var setting_button: Button = %Setting
@onready var quit_button: Button = %Quit
@onready var back_quit_game_button: Button = %BackQuitGame
@onready var back_setting_button: Button = %BackSetting


# First we want to hide every page
func _ready() -> void:
	menu.hide()
	confirmation.hide() # for some reason I needed to make it like this...
	setting.hide()


# waiting for the ESC input
func _input(event: InputEvent) -> void:
	if confirmation.visible:
		return
	
	if setting.visible:
		return
	
	if event.is_action_pressed("menu"):
		pause()
		resume_button.grab_focus()


# make the all sytem paused and show the menu page
func pause():
	print("pause() was called")
	if menu.visible == false: # only when the menu is not visible
		get_tree().paused = true
		Engine.time_scale = 0 #pause the game by preventing autmatical calls of _process and _physics_processs
		menu.show()
		menu.visible = true
	else:
		get_tree().paused = false
		menu.hide()
		menu.visible = false
		Engine.time_scale = 1 #resume the game by allowing autmatical calls of _process and _physics_processs
		
# use the pause() again to make the condition opposite
func _on_resume_pressed() -> void:
	pause()


#go to the setting page
func _on_setting_pressed() -> void:
	setting.show()
	back_setting_button.grab_focus()


# go to the confirmation page
func _on_quit_pressed() -> void:
	print("_on_quit_presssed was called")
	confirmation.show()
	back_quit_game_button.grab_focus()

# quite game
func _on_quit_game_pressed() -> void:
	get_tree().quit()



# back to the previous page from confirmation page
func _on_back_from_confirmation_pressed() -> void:
	confirmation.hide()
	quit_button.grab_focus()



# back to the previous page from setting
func _on_back_from_setting_pressed() -> void:
	setting.hide()
	setting_button.grab_focus()


# get the index that shows how loud Master is and apply the new index with the input date from the slider
func _on_master_value_changed(value: float) -> void:
	var bus_index = AudioServer.get_bus_index("Master")
	AudioServer.set_bus_volume_db(bus_index, linear_to_db(value))


# get the index that shows how loud BGM is and apply the new index with the input date from the slider
func _on_bgm_value_changed(value: float) -> void:
	var bus_index = AudioServer.get_bus_index("BGM")
	AudioServer.set_bus_volume_db(bus_index, linear_to_db(value))


# get the index that shows how loud SFX is and apply the new index with the input date from the slider
func _on_sfx_value_changed(value: float) -> void:
	var bus_index = AudioServer.get_bus_index("SFX")
	AudioServer.set_bus_volume_db(bus_index, linear_to_db(value))
