extends Control

func _ready():
	var orders = ["Burger", "Cheeseburger"]
	Gamedata.current_order = orders.pick_random()
	$Label.text = "Friendship: " + str(Gamedata.friendship) + "\nHey! Can I get a " + Gamedata.current_order + "?"

func _on_kitchen_button_pressed():
	get_tree().change_scene_to_file("res://Kitchen_protype.tscn")
