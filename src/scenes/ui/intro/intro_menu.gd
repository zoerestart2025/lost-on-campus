extends Control

@onready var yes_arrow: TextureRect = %YesArrow
@onready var no_arrow: TextureRect = %NoArrow
@onready var yes_button: Button = %YesButton
@onready var no_button: Button = %NoButton

@export_file("*.tscn") var next_scene: String

@export var menu_music: AudioStream

func _ready() -> void:
	yes_arrow.hide()
	no_arrow.hide()
	
	# Preload the click sound to eliminate  delay when playing for da first time 
	SoundManager.play_sfx_mouse_click()
	SoundManager.sfx_click.stop()
	
	# Grab focus first before connecting signals
	# so the initial focus does not trigger the click sound
	yes_button.grab_focus()
	yes_arrow.show()  # manually show since signal not connected yet
	await get_tree().process_frame
	
	yes_button.focus_entered.connect(on_yes_button_focus_entered)
	yes_button.focus_exited.connect(on_yes_button_focus_exited)
	yes_button.pressed.connect(on_yes_button_pressed)
	
	no_button.focus_entered.connect(on_no_button_focus_entered)
	no_button.focus_exited.connect(on_no_button_focus_exited)
	no_button.pressed.connect(on_no_button_pressed)
	
	# Focus yes_button first
	yes_button.grab_focus()
	
	if menu_music:
		SoundManager.play_slideshow_bgm(menu_music)

func on_yes_button_focus_entered():
	yes_arrow.show()
	SoundManager.play_sfx_mouse_click()

func on_yes_button_focus_exited():
	yes_arrow.hide()
	
func on_yes_button_pressed():
	get_tree().change_scene_to_file(next_scene)

func on_no_button_focus_entered():
	no_arrow.show()
	SoundManager.play_sfx_mouse_click()

func on_no_button_focus_exited():
	no_arrow.hide()

func on_no_button_pressed():
	get_tree().change_scene_to_file("res://scenes/ui/ending/ending_scroll.tscn")
