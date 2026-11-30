extends Control

@export var scroll_speed: float = 40.0
@export var stop_time: float = 3.0

@onready var v_box: VBoxContainer = $ColorRect/VBoxContainer 

const TITLE_FONT = preload("res://assets/game/UI/super-mario-rpg-font.ttf")
const TEAM_LOGO = preload("res://assets/game/UI/credits-logo.png")

var is_stopping = false
var stop_timer = 0.0
var logo_node: Control = null


var credits = [
	{"type": "title", "text": "Lost"},
	{"type": "title", "text": "on"},
	{"type": "title", "text": "Campus"},
	{"type": "spacer", "size": 180},
	
	{"type": "role", "text": "Art Designer"},
	{"type": "name", "text": "Elene Bakradze"},
	{"type": "spacer", "size": 60},
	
	{"type": "role", "text": "Project Coordinator"},
	{"type": "name", "text": "Siqi Zhan"},
	{"type": "spacer", "size": 60},
	
	{"type": "role", "text": "Gameplay Designer"},
	{"type": "name", "text": "Felipe Ramirez"},
	{"type": "spacer", "size": 60},
	
	{"type": "role", "text": "Technical Developer"},
	{"type": "name", "text": "Shoichi Hatano"},
	{"type": "spacer", "size": 60},
	
	{"type": "role", "text": "Documentation"},
	{"type": "name", "text": "Inno Paolo de Leoz"},
	
	{"type": "spacer", "size": 150},
	
	{"type": "header", "text": "Asset Credits"},
	{"type": "spacer", "size": 30},

	{"type": "role", "text": "Sound Effects"},
	{"type": "name", "text": "freesound_community"},
	{"type": "name", "text": "MyInstants.com"},
	{"type": "name", "text": "Siqi Zhan"},
	{"type": "spacer", "size": 60},

	{"type": "role", "text": "Music"},
	{"type": "name", "text": "Intro Menu Music"},
	{"type": "small", "text": "Made with AI using Suno.com"},
	{"type": "spacer", "size": 30},
	
	{"type": "name", "text": "Background Music"},
	{"type": "small", "text": "Luca Bakradze"},
	{"type": "spacer", "size": 30},
	
	{"type": "name", "text": "'Peaceful Intro'"},
	{"type": "name", "text": "Castle 8-bit Stein"},
	{"type": "small", "text": "by Eric Matyas"},
	{"type": "small", "text": "www.soundimage.org"},
	{"type": "spacer", "size": 60},
	
	{"type": "role", "text": "Art"},
	{"type": "name", "text": "Intro and Outro Slides"},
	{"type": "small", "text": "Sebastian Huber"},
	{"type": "spacer", "size": 30},
	
	{"type": "name", "text": "Talking Cat Sprite"},
	{"type": "small", "text": "by Cup Nooble"},
	{"type": "small", "text": "https://cupnooble.itch.io/"},
	{"type": "spacer", "size": 30},
	
	{"type": "name", "text": "Pamphlet Images"},
	{"type": "small", "text": "TH Aschaffenburg Website"},
	{"type": "small", "text": "https://www.th-ab.de/"},

	{"type": "spacer", "size": 150},
	
	{"type": "header", "text": "Special Thanks"},
	{"type": "spacer", "size": 30},

	{"type": "small", "text": "Our professors,"},
	{"type": "small", "text": "our classmates,"},
	{"type": "small", "text": "and everyone who played"},
	{"type": "small" , "text": "our game."},

	{"type": "spacer", "size": 180},

	{"type": "name", "text": "♥"},

	{"type": "spacer", "size": 180},
	
	{"type": "logo"}
]


func _ready():
	# Debug font existence
	print(ResourceLoader.exists("res://assets/game/UI/super-mario-rpg-font.ttf"))

	# Disable inventory during credits
	InventoryWindow.can_open = false

	# Build credits UI
	create_credits_labels()

	# IMPORTANT:
	# We manually control scrolling, so we place VBox at bottom of screen
	v_box.position = Vector2(0, get_viewport_rect().size.y)

	# Optional cleanup flags (safe but not strictly required)
	v_box.clip_contents = false


func _process(delta: float) -> void:
	if is_stopping:
		stop_timer += delta

		if stop_timer >= stop_time:
			get_tree().change_scene_to_file("res://scenes/ui/ending/thankYou.tscn")

		return

	# ----------------------------
	# SCROLL MOVEMENT
	# ----------------------------
	v_box.position.y -= scroll_speed * delta

	# ----------------------------
	# STOP WHEN LOGO IS CENTERED
	# ----------------------------
	if logo_node:
		var viewport_center_y = get_viewport_rect().size.y * 0.5

		# IMPORTANT:
		# Use LOCAL position inside VBox, NOT global_position
		var logo_center_y = v_box.position.y + logo_node.position.y + (logo_node.size.y * 0.5)

		# When logo reaches screen center → lock scroll
		if logo_center_y <= viewport_center_y:
			var correction = viewport_center_y - logo_center_y
			v_box.position.y += correction

			is_stopping = true


func create_credits_labels():
	for item in credits:
		match item["type"]:

			"title":
				create_label(
					item["text"],
					48,
					Color("18CCC3"),
					TITLE_FONT,
					16,
					15
				)

			"header":
				create_label(item["text"], 38, Color.WHITE)

			"role":
				create_label(item["text"], 20, Color("AAAAAA"))

			"name":
				create_label(item["text"], 28, Color.WHITE)

			"small":
				create_label(item["text"], 22, Color("CCCCCC"))

			"logo":
				create_logo()

			"spacer":
				create_spacer(item["size"])


func create_label(
	text: String,
	size: int,
	color: Color,
	font: FontFile = null,
	outline_size := 0,
	line_spacing := 0
):
	var l = Label.new()

	l.text = text
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER

	l.add_theme_font_size_override("font_size", size)
	l.add_theme_color_override("font_color", color)

	if font:
		l.add_theme_font_override("font", font)

	if outline_size > 0:
		l.add_theme_constant_override("outline_size", outline_size)
		l.add_theme_color_override("font_outline_color", Color.BLACK)

	if line_spacing > 0:
		l.add_theme_constant_override("line_spacing", line_spacing)

	v_box.add_child(l)


func create_spacer(height: int):
	var s = Control.new()
	s.custom_minimum_size.y = height
	v_box.add_child(s)


func create_logo():
	var texture_rect := TextureRect.new()

	texture_rect.texture = TEAM_LOGO

	# Proper scaling for UI logo (prevents huge 1280x700 issue)
	texture_rect.expand_mode = TextureRect.EXPAND_FIT_WIDTH_PROPORTIONAL
	texture_rect.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED

	# Smaller visual size (THIS is what actually controls it)
	texture_rect.custom_minimum_size = Vector2(260, 150)

	texture_rect.size_flags_horizontal = Control.SIZE_SHRINK_CENTER

	v_box.add_child(texture_rect)

	logo_node = texture_rect


func _input(event: InputEvent) -> void:
	# Hold to speed up credits
	if event.is_action_pressed("interact"):
		scroll_speed = 250.0

	if event.is_action_released("interact"):
		scroll_speed = 40.0 
