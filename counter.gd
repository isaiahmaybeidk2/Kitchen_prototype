extends Control

var orders = ["Burger", "Cheeseburger"]

func _ready():
	Gamedata.current_regular = Gamedata.regulars.pick_random()
	Gamedata.current_order = orders.pick_random()
	$CustomerBox.color = Gamedata.current_regular["color"]
	$Label.text = "Friendship: %s\n%s: %s\n(order: %s)" % [ 
		Gamedata.friendship,
		Gamedata.current_regular["name"],
		Gamedata.current_regular["line"],
		Gamedata.current_order
	]
	
func _on_kitchen_button_pressed():
	get_tree().change_scene_to_file("res://Kitchen_prototype.tscn")
