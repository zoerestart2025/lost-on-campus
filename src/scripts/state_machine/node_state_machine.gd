class_name NodeStateMachine
extends Node

@export var initial_node_state : NodeState
@onready var player: Player = $".."

var node_states : Dictionary = {}
var current_node_state : NodeState
var current_node_state_name : String

func _ready() -> void:
	for child in get_children():
		if child is NodeState:
			node_states[child.name.to_lower()] = child
			child.transition.connect(transition_to) # making a list of movement child notes.
	
	if initial_node_state:
		initial_node_state._on_enter()
		current_node_state = initial_node_state # This ensures that the player is idle at first with the inspector


func _process(delta : float) -> void: # This updates what is displayed on the screen at the fastest speed depnending on the computer.
	if current_node_state:
		current_node_state._on_process(delta)


func _physics_process(delta: float) -> void: # This calculates related to physical law like movement or collision.
	# When UI windows are open, the player cannot go to the next state.
	if ConversationWindow.is_open or MessageWindow.visible or InventoryWindow.visible: 
		player.velocity = Vector2.ZERO # make the player's speed zero
		player.update_animation("idle") # update the player directoin to make it natural
		return
	
	if current_node_state:
		current_node_state._on_physics_process(delta)
		current_node_state._on_next_transitions() # This checks current situatioin and wheater it should move to the next state.



func transition_to(node_state_name : String) -> void:
	if node_state_name == current_node_state.name.to_lower():
		return
	
	var new_node_state = node_states.get(node_state_name.to_lower())
	
	if !new_node_state:
		return
	
	if current_node_state:
		current_node_state._on_exit()
	
	new_node_state._on_enter()
	
	current_node_state = new_node_state
	current_node_state_name = current_node_state.name.to_lower()
