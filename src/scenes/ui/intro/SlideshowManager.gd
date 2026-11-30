extends Control

@onready var slide_node = $Slide
@onready var anim = $AnimationPlayer

@export var slides: Array[String] = [] # Paths must be like: res://assets/game/Intro/slide_4.jpg
@export_file("*.tscn") var next_scene: String
@export var is_first_intro: bool = false
@export var is_last_intro: bool = false
@export var is_outro: bool = false


# Set how long each slide will display
var display_time := 2.5

func _ready():
	await get_tree().process_frame
	
	if is_outro:
		print("OUTRO READY")
		SoundManager.play_slideshow_bgm(preload("res://assets/game/Audio/start_menu_music.mp3"))
	
	#run_slideshow()
	
	# For some resaon, this doesnt work well without await...
	await run_slideshow()
	
	# If first intro, then we just change scene to the search window
	# If last intro, then we need to use SceneManager to change to the campus scene to start the game
	# This condition was made because the player sprite was not showing up if we just change scene 
	# as normal without SceneManager
	if !is_last_intro:
		get_tree().change_scene_to_file(next_scene)
	else:
		GameState.flags["came_from_intro"] = true # this will prevent the transition sound  between scenes from playing
		EventBus.game_started.emit()
		EventBus.transition_requested.emit("res://LostOnCampus/MainCampus.tscn", "SpawnPoint")


#func show_logo():
	# Play music for first intro
	#MusicManager.play(preload("res://assets/game/ladyfingers.mp3"))
	# slide_node already has the logo texture set in the editor, so no need to load anything
	#anim.play("fade_in")
	#await anim.animation_finished
	#await get_tree().create_timer(2.0).timeout  # hold logo for 2 seconds
	#anim.play("fade_out")
	#await anim.animation_finished


func run_slideshow():
	await get_tree().process_frame
	#for s in slides:
		#await show_slide(s)
		#print("SLIDE " + s + " PRINTED")
	
	var current_scene = get_tree().current_scene
	
	print("The actual path of current_scene:", current_scene.scene_file_path)
	
	# if current scene is in group of opening, play the bgm until the next specific slide
	if is_first_intro:
		SoundManager.play_slideshow_bgm(preload("res://assets/game/Audio/Peaceful-Intro.ogg"))
	
	
	# Switch music at a specific slide
	for i in range(slides.size()):	
		if i == 3 and is_last_intro:  
			SoundManager.stop_slideshow_bgm()
			SoundManager.play_from(preload("res://assets/game/Audio/Castle-8-Bit-Stein.ogg"), 30.0)
		await show_slide(slides[i])




func show_slide(path: String):
	var texture = load(path)
	slide_node.texture = texture
	anim.play("fade_in")
	await anim.animation_finished
	await get_tree().create_timer(display_time).timeout
	anim.play("fade_out")
	await anim.animation_finished
