extends PanelContainer

@onready var name_label: Label = %NameLabel
@onready var desc_label: Label = %DescLabel
@onready var item_icon: TextureRect = %ItemIcon

var item_data: Dictionary = {}

# This method is used by inventory_window.gd by creating an instance of the item_card scene (line 15)
# The parameter in this method will come from the item collected or received 
# by the player, sent to inventory_window.gd via EventBus 
func setup(item: Dictionary) -> void:
	item_data = item
	name_label.text = item["name"]
	desc_label.text = item["description"]
	if item.has("icon"):
		item_icon.texture = load(item["icon"])
	else:
		item_icon.hide()


func set_highlighted(is_selected: bool):
	if is_selected:
		modulate = Color(1.5, 1.5, 1.5)  # Brighten the whole card when highlighted
	else:
		modulate = Color(1, 1, 1)  # Back to normal
