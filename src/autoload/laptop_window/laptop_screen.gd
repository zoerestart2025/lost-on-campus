extends CanvasLayer


func _ready() -> void:
	hide()

func _on_enroll_pressed() -> void:
	#SoundManager.play_sfx_mouse_click()
	hide()
	get_tree().change_scene_to_file("res://scenes/ui/ending/ending_scroll.tscn")


func _on_back_pressed() -> void:
	#SoundManager.play_sfx_mouse_click()
	get_tree().paused = false
	hide()
