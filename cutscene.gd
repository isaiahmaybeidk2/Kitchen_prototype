extends Control

var lines = [
	"Boss: I KNEW IT! Someone put a curse on the pickles!", 
	"Analyst: Um sir you um didn't replace the pickle stocks.", 
	"Diplomat: Wait... so nobody realize I ate the whole thing",
	"Explorer: Group hug!! Burgers for everyone"
]
var index = 0 

func _ready():
	if Gamedata.day == 2:
		lines = [
			"Boss: Day 2 was busy! That BBQ dip is a hit.",
			"Diplomat: The whole town is talking about this place."
		]
	elif Gamedata.day == 3:
		if Gamedata.total_friendship >= 70: 
			lines = [
				"ENDING A: Best 3 days this town diner has ever seen!",
				"Explorer: Burger for eveyone we saved the shop!"
				]
		else:
			lines = [ 
				"ENDING B: Rough shift... the pickle curse got the best of us.",
				"Ana: We may need to rethink our kitchen strategy."
			]	
	$Label.text = lines[0]

func _on_button_pressed():
	index += 1 
	if index < lines.size(): 
		$Label.text = lines[index]
	else:
			if Gamedata.day < 3: 
				Gamedata.day += 1 
				Gamedata.friendship = 0 # Rests today's 3-order goal for the new day 
				get_tree().change_scene_to_file("res://counter.tscn")
			
			else: 
				Gamedata.day = 1 
				Gamedata.friendship = 0
				Gamedata.total_friendship = 0 
				get_tree().change_scene_to_file("res://counter.tscn")
