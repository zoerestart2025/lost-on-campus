extends Node2D

@export var min_wait: float = 5.0
@export var max_wait: float = 15.0

var bird_scene = preload("uid://cqbf8rcqou87t")

# Each type defines animation, direction, speed, and which side it spawns from
const BIRD_TYPES = [
	{
		"animation": "bird_northwest",
		"direction": Vector2(-1, -0.4),
		"speed": 80.0,
		"spawn_side": "right"
	},
	{
		"animation": "bird_southeast",
		"direction": Vector2(1, 0.4),
		"speed": 80.0,
		"spawn_side": "left"
	},
	{
		"animation": "bird_up",
		"direction": Vector2(0, -1),
		"speed": 90.0,
		"spawn_side": "bottom"
	},
	{
		"animation": "bird_down",
		"direction": Vector2(0, 1),
		"speed": 90.0,
		"spawn_side": "top"
	}
]

func _ready():
	_schedule_next_bird()

func _schedule_next_bird():
	await get_tree().create_timer(randf_range(min_wait, max_wait)).timeout
	_spawn_bird()
	_schedule_next_bird()

func _spawn_bird():
	var camera = get_tree().current_scene.find_child("Camera2D", true, false)
	if camera == null:
		return

	var bounds = get_camera_bounds(camera)

	var type = BIRD_TYPES[randi() % BIRD_TYPES.size()]
	var bird = bird_scene.instantiate()
	get_tree().current_scene.add_child(bird)

	# Add safe spawn padding so bird starts OFFSCREEN
	var padding = 80.0

	match type["spawn_side"]:
		"left":
			bird.position = Vector2(
				bounds["left"] - padding,
				randf_range(bounds["top"], bounds["bottom"])
			)

		"right":
			bird.position = Vector2(
				bounds["right"] + padding,
				randf_range(bounds["top"], bounds["bottom"])
			)

		"top":
			bird.position = Vector2(
				randf_range(bounds["left"], bounds["right"]),
				bounds["top"] - padding
			)

		"bottom":
			bird.position = Vector2(
				randf_range(bounds["left"], bounds["right"]),
				bounds["bottom"] + padding
			)

	bird.setup(type)


func get_camera_bounds(camera: Camera2D):
	var screen_size = get_viewport_rect().size
	var zoom = camera.zoom

	# half-size of visible area in WORLD units
	var half_size = (screen_size * 0.5) * zoom

	return {
		"left": camera.global_position.x - half_size.x,
		"right": camera.global_position.x + half_size.x,
		"top": camera.global_position.y - half_size.y,
		"bottom": camera.global_position.y + half_size.y
	}
