extends CanvasLayer

@onready var hint: Label = %Hint
@onready var anim: AnimationPlayer = $AnimationPlayer

func _ready() -> void:
	hint.visible = false
	EventBus.diego_quest_started.connect(show_hint)

func show_hint() -> void:
	print("InventoryHint _ready called")
	hint.visible = true
	anim.play("pulse")

func _unhandled_input(event: InputEvent) -> void:
	if not hint.visible:
		return
	if event.is_action_pressed("ui_inventory"):
		hint.visible = false
		anim.stop()
		hint.modulate.a = 1.0
