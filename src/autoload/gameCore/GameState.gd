extends Node

#const PROFESSOR_DORM = preload("uid://ccwn3gxrueifu")

func _ready() -> void:
	EventBus.quest_completed.connect(check_all_quests_clear)

func check_all_quests_clear() -> void:
	# checks if all quests are done
	var q1 = flags.get("diego_quest_done", false)
	var q2 = flags.get("lunch_lady_quest_done", false)
	var q3 = flags.get("nervous_nellie_quest_done", false)
	var q4 = flags.get("leo_quest_done", false)
	var q5 = flags.get("landlord_quest_done", false)
	
	if q1 or q2 or q3 or q4 or q5:
		print("==========Current progress==========")
		print("diego_quest_done ",flags.get("diego_quest_done", false))
		print("lunch_lady_quest_done ",flags.get("lunch_lady_quest_done", false))
		print("nervous_nellie_quest_done ",flags.get("nervous_nellie_quest_done", false))
		print("leo_quest_done ",flags.get("leo_quest_done", false))
		print("landlord_quest_done ", flags.get("landlord_quest_done", false))
	
	# for debugging
	#if q5:
		#print("All quests are done!")
		#spawn_professor()
		
	if q1 and q2 and q3 and q4 and q5:
		print("All quests are done!")
		flags["all_quests_done"] = true


var target_marker_name: String = "":
	set(value):
		if value != "":
			print("Set a new Global.target_marker_name: ", value)
		else:
			print("Reset Global.target_marker_point")
			
		target_marker_name = value

var player_direction: Vector2 = Vector2.DOWN

# This is a dictionary of game state flags to help with dialogue changes and list collected items.
var flags: Dictionary = {}

# Blocks NPC interaction when needed
var is_busy:bool = false;

# Not allow users to close message_window only during ticketmachine is working.
var ticket_machine_working: bool = false;

# Not allow users to use close() in message_window.gd
var entrance_using_message_window: bool = false;
