extends Node

signal game_started
signal transition_requested(scene_path: String, marker_name: String)
signal transition_finished
signal item_picked_up(item_data: Dictionary)
signal inventory_updated(current_items: Array)
signal give_pamphlet(pamphlet_data: Dictionary)
signal call_function_in_conversation(event_name: String)
signal quest_completed(quest_name: Dictionary)
signal request_spawn_proffesor
signal request_spawn_portal
# for the inventory hint
signal diego_quest_started 
signal request_show_object
