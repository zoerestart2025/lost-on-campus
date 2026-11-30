extends CanvasLayer

@onready var title_label: Label = %TitleLabel
@onready var image: TextureRect = %Image
@onready var content_label: Label = %ContentLabel

func _ready():
	hide()
	EventBus.give_pamphlet.connect(show_pamphlet)



func show_pamphlet(data: Dictionary):
	title_label.text = data.get("pamphlet_title", "")
	content_label.text = data.get("pamphlet_content", "")
	
	var pamphlet_image_path = data.get("pamphlet_image", "")
	if pamphlet_image_path != "":
		image.texture = load(pamphlet_image_path)
		image.show()
	else:
		image.hide()
	
	show()

func _input(event: InputEvent):
	if not visible:
		return
	if event.is_action_pressed("interact"):
		hide()
