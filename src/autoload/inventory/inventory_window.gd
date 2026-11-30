extends CanvasLayer
@onready var grid: GridContainer = %GridContainer
@export var item_card_scene: PackedScene

var can_open: bool = true

# Create an array for highlighting and selecting
var cards: Array = []
var selected_index: int = 0


func _ready() -> void:
	EventBus.inventory_updated.connect(_on_inventory_updated)
	visible = false

func _on_inventory_updated(current_items: Array):
	# Clear the old items in the inventory just in case first
	for old_card in grid.get_children():
		old_card.queue_free()
	
	cards.clear()
	selected_index = 0
	
	for item in current_items:
		var card = item_card_scene.instantiate() # Make a new item_card_scene but without any contents yet
		grid.add_child(card) # Insert the new card but with no contents
		card.setup(item) # Here finally add the contents of the items you picked using the function defined in item_card.gd
		cards.append(card) # Add card to an array of cards for highlighting purposes

	if visible:
		_update_highlight()


func _input(event):
	if event.is_action_pressed("ui_inventory"):
		visible = !visible
		get_tree().paused = visible
		_update_highlight()
	
	if not visible:
		return
	
	
	const COLUMNS = 2

	if event.is_action_pressed("ui_right") and cards.size() > 0:
		if selected_index + 1 < cards.size():
			selected_index += 1
			_update_highlight()

	if event.is_action_pressed("ui_left") and cards.size() > 0:
		if selected_index - 1 >= 0:
			selected_index -= 1
			_update_highlight()

	if event.is_action_pressed("ui_down") and cards.size() > 0:
		if selected_index + COLUMNS < cards.size():
			selected_index += COLUMNS
			_update_highlight()

	if event.is_action_pressed("ui_up") and cards.size() > 0:
		if selected_index - COLUMNS >= 0:
			selected_index -= COLUMNS
			_update_highlight()
	
	if event.is_action_pressed("interact") and cards.size() > 0:
		var selected_card = cards[selected_index]
		var item_data = selected_card.item_data

		if item_data.get("is_pamphlet", false):
			# toggle pamphlet
			if PamphletWindow.visible:
				PamphletWindow.hide()
			else:
				PamphletWindow.show_pamphlet(item_data)

			# Always close inventory when interacting with pamphlet
			visible = false
			get_tree().paused = false
			_update_highlight()


func _update_highlight():
	for i in range(cards.size()):
		# Only sets true for the index that matches the selected_index
		cards[i].set_highlighted(i == selected_index)
