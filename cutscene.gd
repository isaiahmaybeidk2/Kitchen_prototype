extends Control

var lines = [
	"Boss: I KNEW IT! Someone put a curse on the pickles!", 
	"Analyst: Um sir you um didn't replace the pickle stocks.", 
	"Diplomat: Wait... so nobody realize I ate the whole thing",
	"Explorer: Group hug!! Burgers for everyone"
]
var index = 0 

func _ready():
	$Label.text = lines[index]

func _on_button_pressed():
	index += 1 
	if index < lines.size(): 
		$Label.text = lines[index]
	else:
		Gamedata.day += 1 
		Gamedata.friendship = 0 # Rests today's 3-order goal for the new day 
		get_tree().change_scene_to_file("res://counter.tscn")
