class_name NPC
extends CharacterBody2D

var is_player_nearby: bool = false

# These variables will be updated by NPC instances
var check_item_enabled: bool = false
var required_item_id: String = ""

func _ready() -> void:
	# NPCs stand forward by default
	$AnimatedSprite2D.play("npc_front") 
	

func _on_area_2d_body_entered(body: Node2D) -> void:
	print("This sprite is within talking range: ", body.name)
	if body is Player:
		is_player_nearby = true
		

func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		is_player_nearby = false
		#ConversationWindow.close_message()
		


func _unhandled_input(event: InputEvent) -> void:
	if not event.is_action_pressed("talk"):
		return
	if ConversationWindow.is_open or not is_player_nearby:
		return
	if ConversationWindow.can_open:
		_interact()
		print("ConversationWindow can open")
		get_viewport().set_input_as_handled() # get the input attention and never let it go.
	else:
		print("ConversationWindow cannot open")


# This will be overridden by NPC instances
func _interact():
	pass  


# This is only activated if the specific NPC needs an item
# This will delete item if:
# 			1) player has it
#			2) player interacts with the NPC who needs it
# Finally, this will also influence which dialogue node the NPC will use 

func _has_required_item() -> bool:
	if check_item_enabled:
		return InventoryManager.has_item_id(required_item_id)
	return false
