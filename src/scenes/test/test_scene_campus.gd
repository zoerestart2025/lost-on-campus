extends Node2D


func _ready():
	await get_tree().process_frame
	SoundManager.ssbgm_fader.play("fade_out")
	await get_tree().create_timer(1).timeout

	_may_monologue()
	SoundManager.stop_slideshow_bgm()

func _may_monologue():
	# A flag for this monologue is saved when it runs so the game remembers to run it only one time
	if not GameState.flags.get("may_intro_done", false):
		GameState.flags["may_intro_done"] = true
		ConversationWindow.start_dialogue(may_dialogue, "start")
	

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
		"text": "I need to find someone who can explain what's going on.",
	}
}
