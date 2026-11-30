extends Node2D

# For the music to be played in the intro and outro
@onready var slidesPlayer = %SlideshowBGM
@onready var ssbgm_fader: AnimationPlayer = %ssbgm_fader

@onready var sfx_transition: AudioStreamPlayer2D = %transition
@onready var bgm_outside: AudioStreamPlayer2D = %outside
@onready var bgm_inside: AudioStreamPlayer2D = %inside
@onready var sfx_fader: AnimationPlayer = %sfx_fader
@onready var bgm_fader: AnimationPlayer = %bgm_fader
@onready var achieving: AudioStreamPlayer2D = %achieving
@onready var sfx_mad: AudioStreamPlayer2D = %mad
@onready var sfx_surprised: AudioStreamPlayer2D = %surprise
@onready var sfx_huh: AudioStreamPlayer2D = %huh
@onready var sfx_huhZ: AudioStreamPlayer2D = %huhZ
@onready var sfx_greeting_1: AudioStreamPlayer2D = %greeting1
@onready var sfx_greeting_2: AudioStreamPlayer2D = %greeting2
@onready var sfx_walking_on_grass_1: AudioStreamPlayer2D = %walking_on_grass1
@onready var sfx_walking_on_grass_2: AudioStreamPlayer2D = %walking_on_grass2
@onready var sfx_common: AudioStreamPlayer2D = %common
@onready var sfx_epic: AudioStreamPlayer2D = %epic
@onready var sfx_legend: AudioStreamPlayer2D = %legend
@onready var sfx_ticket_machine: AudioStreamPlayer2D = %ticket_machine
@onready var sfx_locked_door: AudioStreamPlayer2D = %locked_door
@onready var sfx_click: AudioStreamPlayer2D = %click
@onready var sfx_failure: AudioStreamPlayer2D = %failure
@onready var sfx_yipiee: AudioStreamPlayer2D = %yipiee
@onready var sfx_67: AudioStreamPlayer2D = %sixSeven
@onready var sfx_stomach: AudioStreamPlayer2D = %stomach_growl
@onready var sfx_faaah: AudioStreamPlayer2D = %faaah
@onready var sfx_boom: AudioStreamPlayer2D = %boom
@onready var sfx_sup: AudioStreamPlayer2D = %sup
@onready var sfx_cinematic: AudioStreamPlayer2D = %cinematic

# SFX variation upon picking an item up
@onready var sfx_map_item_picked_up = {
	"common": sfx_common,
	"epic": sfx_epic,
	"legend": sfx_legend,
	"achievement": achieving
}

# SFX variations in dialogue
@onready var sfx_map_in_dialogue = {
	"mad": sfx_mad,
	"surprised": sfx_surprised,
	"huh": sfx_huh,
	"greeting1": sfx_greeting_1,
	"greeting2": sfx_greeting_2,
	"wow": sfx_legend,
	"stomach": sfx_stomach,
	"huhZ": sfx_huhZ,
	"67": sfx_67,
	"yippie": sfx_yipiee,
	"boom": sfx_boom,
	"faaah": sfx_faaah,
	"sup": sfx_sup,
	"cinematic": sfx_cinematic,
	"portal": sfx_transition
}


func _ready() -> void:
	print("initial volume:", slidesPlayer.volume_db)
	EventBus.transition_requested.connect(_on_transition_requested)
	EventBus.transition_finished.connect(_on_transition_finished)
	EventBus.item_picked_up.connect(_on_item_picked_up)
	check_current_location_and_play() # For debug. eventually we should delete this one.

# The bgm fades out and the transition_sfx returns the original the se turned no volume when the transtion happened before    
# _arg1 and _arg2 parameters are ignored, hence naming them with an underscore
func _on_transition_requested(_arg1, _arg2): 
	# Do not play any other sounds anymore except outro music if Player enters portal to end the game
	if GameState.flags.get("portal_entered", false):
		bgm_outside.stop()
		return
	
	#stop_all_bgm()
	bgm_fader.play("fade_out")
	sfx_fader.play("fade_in")
	play_sfx_transition()

# When the transition ends, the transition_sfx fades out and the selected music plays gradually
func _on_transition_finished():
	check_current_location_and_play()
	bgm_fader.play("fade_in")
	sfx_fader.play("fade_out")

# check the current scene and play the apporpriate music.
func check_current_location_and_play():
	var current_scene = get_tree().current_scene
	
	print("=== DEBUG SCENE ===")
	print("current_scene:", current_scene)
	print("scene name:", current_scene.name)
	print("scene path:", current_scene.scene_file_path)
	print("groups:", current_scene.get_groups())
	
	
	if current_scene == null:
		print("Error: cannnot find the current scene")
		return
	
	if current_scene.is_in_group("inside"): # if the current scene is in the group of Inside
		switch_to_inside()
	
	elif current_scene.is_in_group("outside"): # if the current scene is in the group of Outise
		switch_to_outside()
	else:
		print("The current scene doesnt belong to any groups")

# The outside music stops and inside music starts
func switch_to_inside():
	if bgm_outside.playing:
		bgm_outside.stop()
	
	if not bgm_inside.playing:
		bgm_inside.play()
	
	print("Playing bgm_inside")

# The inside music stops and outside muisc starts
func switch_to_outside():
	if bgm_inside.playing:
		bgm_inside.stop()
	
	# This condition ensures a delay after coming in from the intro slides
	# TODO: This should be FIXED before game completion as it is fragile
	#if GameState.flags.get("came_from_intro", false):
		#await get_tree().create_timer(3).timeout
		#GameState.flags["came_from_intro"] = false # back to false because we dont want the timeout everytime player goes outside
	
	if not bgm_outside.playing:
		bgm_outside.play()
	
	print("Playing bgm_outside")

# have the fadeout in the sfx_transition
func play_sfx_transition():
	# Dont play this sound if coming from intro scene to main game
	if GameState.flags.get("came_from_intro", false):
		return
	
	sfx_transition.play()

# Pick one sfx from sfx_map_item_picked_up and play it
func _on_item_picked_up(item_data: Dictionary): # Need to have the same number of signatures as the emitted signatures from collectable componets
	if item_data.has("sfx"):
		var sfx = item_data["sfx"]
		if sfx_map_item_picked_up.has(sfx):
			var stream = sfx_map_item_picked_up[sfx]
			stream.play()
		else:
			print("No sfx_data found in sfx_map_item_picked_up")
	else:
		print("No sfx_data found in item_data")

# Pick one sfx from sfx_map_in_dialogue and play it
func play_sfx_in_dialogue(sfx: String):
	if sfx_map_in_dialogue.has(sfx):
		var stream = sfx_map_in_dialogue[sfx]
		stream.play()
	else:
		print("Error: Not found SFX")


func play_sfx_walking_on_grass_1():
	sfx_walking_on_grass_1.play()

func play_sfx_walking_on_grass_2():
	sfx_walking_on_grass_2.play()

func play_sfx_ticket_machine():
	sfx_ticket_machine.play()

func play_sfx_locked_door():
	sfx_locked_door.play()

func play_sfx_mouse_click():
	sfx_click.play()

func play_sfx_failure():
	sfx_failure.play()
	
func play_sfx_yipiee():
	sfx_yipiee.play()
	
func play_sfx_67():
	sfx_67.play()


# Play bgm music in the intro and outro
func play_slideshow_bgm(stream: AudioStream):
	# Don't restart if same track is already playing
	if slidesPlayer.stream == stream and slidesPlayer.playing:
		return
	
	# THIS IS IMPORTANT, it ensures the volume is not -80 cause by the fader for SlideshowBGM
	# The audio fader exists so the transition from intro bgm to gameplay bgm is smooth
	slidesPlayer.volume_db = 0 
	slidesPlayer.stream = stream
	stream.loop = true
	slidesPlayer.playing = true
	
	print("playing:", slidesPlayer.playing)


func stop_slideshow_bgm():
	if (slidesPlayer == null): return # Debugging line. DELETE when game is finished
	slidesPlayer.stop()


# Maybe not needed. Delete if unused upon project completion
func set_volume(db: float):
	slidesPlayer.volume_db = db
	
	
# Starting the song from a specific part using seconds 
# This wil not be needed once we create actual intro music so DELETE when game is complete
func play_from(stream: AudioStream, position_seconds: float):
	slidesPlayer.stream = stream
	slidesPlayer.playing = true
	slidesPlayer.seek(position_seconds)
