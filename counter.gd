extends Control

var orders = ["Burger", "Cheeseburger"]

func _ready():
	if Gamedata.day >= 2: 
		orders = ["Burger", "Cheeseburger", "BBQ Burger"]
	elif Gamedata.day >= 3: 
		orders = ["Burger", "Cheeseburger", "Fries", "Deluxe"]
	
	Gamedata.current_regular = Gamedata.regulars.pick_random()
	Gamedata.current_order = orders.pick_random()
	$CustomerBox.color = Gamedata.current_regular["color"]
	$Label.text = "Goal: Serve 3 orders (30 Friendship) for Cutscene!\nTip: Save 20 Coins to buy the Tip Jar upgrade.\n\nFriendship: %s/3 | Coins: %s\n%s: %s\n(order: %s)" % [ 
		Gamedata.friendship,
		Gamedata.coins,
		Gamedata.current_regular["name"],
		Gamedata.current_regular["line"],
		Gamedata.current_order
	]
	
func _on_kitchen_button_pressed():
	get_tree().change_scene_to_file("res://Kitchen_prototype.tscn")


func _on_upgrade_button_pressed() -> void:
	if Gamedata.coins >= 20:
		Gamedata.coins -= 20
		Gamedata.bonus_coins += 5  
		$Label.text = "Friendship: %s | Coins: %s\n%s: %s\n(Order: %s)" % [  
			Gamedata.friendship,
			Gamedata.coins,
			Gamedata.current_regular["name"],
			Gamedata.current_regular["line"], 
			Gamedata.current_order
		]


func _on_time_button_pressed() -> void:
	if Gamedata.coins >= 15:
		Gamedata.coins -= 15
		Gamedata.extra_time += 5 
		$Label.text = "Friendship: %s | Coins %s\n%s: %s\n(Order: %s)" % [
			Gamedata.friendship, 
			Gamedata.coins, 
			Gamedata.current_regular["name"],
			Gamedata.current_regular["line"],
			Gamedata.current_order
		]
	
	
