extends StaticBody2D

# Change the color of trees in the Inspector 
@export_enum("Green", "Yellow", "Red") var tree_color: String = "Green"

func _ready():
	# Turn them all off first
	$canopy1.visible = false
	$canopy2.visible = false
	$canopy3.visible = false
	
	if tree_color == "Green":
		$canopy1.visible = true
	elif tree_color == "Red":
		$canopy2.visible = true
	elif tree_color == "Yellow":
		$canopy3.visible = true
