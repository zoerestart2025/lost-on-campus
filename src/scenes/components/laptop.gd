extends Node2D

var is_nearby: bool = false


func _ready() -> void:
	LaptopScreen.hide()


func _on_area_2d_body_entered(body: Node2D) -> void:
	is_nearby = true


func _on_area_2d_body_exited(body: Node2D) -> void:
	is_nearby = false


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("interact") and is_nearby == true:
		if not LaptopScreen.visible:
			SoundManager.play_sfx_mouse_click()
			LaptopScreen.show()
