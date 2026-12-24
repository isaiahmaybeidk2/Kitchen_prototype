extends Node

var current_order = "Burger"
var friendship = 0 

var coins = 0 
var bonus_coins = 0 
var day = 1 
var total_friendship = 0
var extra_time =  0   
var has_decoration = false 


var regulars = [
	{"name": "Analyst", "color": Color.DODGER_BLUE, "line": "Statistically, your Burger is optimal."},
	{"name": "Diplomat", "color": Color.CRIMSON, "line": "oh-um, could I trouble you for a cheeseburger?"},
	{"name": "Explorer", "color": Color.LIME_GREEN, "line": "Yo!! Hit me with your best shot!"}
]
var current_regular = regulars[0]
