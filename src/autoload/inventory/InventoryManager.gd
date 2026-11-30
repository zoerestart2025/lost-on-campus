extends Node

var inventory = {}


func _ready() -> void:
	if EventBus.item_picked_up.connect(_on_item_picked_up):
		print("Caught the signal")
	EventBus.give_pamphlet.connect(_on_item_picked_up)


# Putting the item data in the inventory (not only names)
func _on_item_picked_up(item_data: Dictionary): 
	var item_id = item_data.get("id")
	inventory[item_id] = item_data
	print("Put ", item_data, " in the inventory")
	
	# Tells that the inventory was just updated to the inventory window via bus
	EventBus.inventory_updated.emit(inventory.values()) 


func remove_item(target_id: String):
	if inventory.has(target_id):
		inventory.erase(target_id)
		EventBus.inventory_updated.emit(inventory.values())


# Checking if the player has a required item by its id
func has_item_id(target_id: String) -> bool: 
	return inventory.has(target_id)
