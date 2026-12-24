extends Node2D

var recipes = { 
	"Burger": ["Bun", "Patty"],
	"Cheeseburger": ["Bun", "Patty", "Cheese"],
	"BBQ Burger": ["Bun", "Patty", "BBQ"]
}

var current_order = "Burger"
var plate = []

func _on_bunbutton_pressed():
	plate.append("Bun")
	print("Plate: ", plate)
func _on_patty_button_pressed():
	plate.append("Patty")
	print("Plate: ", plate)
func _on_cheese_button_pressed():
	plate.append("Cheese")
	print("Plate: ", plate)



func _on_serve_button_pressed():
	$Timer.stop()
	# Flexible order check 
	var sorted_plate = plate.duplicate()
	var sorted_recipe = recipes[Gamedata.current_order].duplicate()
	sorted_plate.sort()
	sorted_recipe.sort()
	
	# player does well 
	if sorted_plate == sorted_recipe:
		Gamedata.friendship += 10
		Gamedata.total_friendship += 10 
		Gamedata.coins += 10 +Gamedata.bonus_coins 
		$OrderLabel.text = "YUMYMYMYMYM! + 10 friendship!"
	else:
		$OrderLabel.text = "um no bro try again -10 friendship"
	
	plate.clear()
	await get_tree().create_timer(1.2).timeout
	if Gamedata.friendship == 30:
		get_tree().change_scene_to_file("res://cutscene.tscn")
	else:
		get_tree().change_scene_to_file("res://counter.tscn")
	
	if sorted_plate == sorted_recipe:
		print("YUMMY! +10 friendship! ")
	else:
		print("... its the wrong ingredients. ;-; ")
		
	
	plate.clear()
	
func _ready():
	$BBQButton.visible = Gamedata.day >= 2 
	var steps = "+".join(recipes[Gamedata.current_order])
	$OrderLabel.text = "Order: " + Gamedata.current_order + " ("+ steps +")"
	$Timer.wait_time += Gamedata.extra_time
	$Timer.start()
	
func _process(_delta):
	if not $Timer.is_stopped():
		var steps = "+".join(recipes[Gamedata.current_order])
		$OrderLabel.text = "Order: " + Gamedata.current_order + " (" + steps + ")\nTime Left: " + str(ceil($Timer.time_left)) + "s"

func _on_timer_timeout() -> void:
	Gamedata.friendship -= 10 
	$OrderLabel.text = "Time's up! -10 Friendship!" 
	plate.clear()
	await get_tree().create_timer(1.2).timeout 
	get_tree().change_scene_to_file("res://counter.tscn")


func _on_bbq_button_pressed() -> void:
	plate.append("BBQ")
	print("Plate: ", plate)
