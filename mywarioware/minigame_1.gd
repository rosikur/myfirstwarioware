extends Node2D
@onready var themed_timer: Node2D = $ThemedTimer 
# ^^^ You dragged this in the scene by the way 


var garlic_collected = 0 # just keeping track of garlic collected
var timer_end = false # boolean (true or false) stating whether the timer ended
var already_left = false # NEW: stops _process running the exit code every frame

func _ready() -> void:

		#Below you can see that I have a function that I named. I grab a 
		#function from it that was created in it's script and use `await` to 
		# tell the script to wait for a signal, or for when a function finshes


	await themed_timer.Timer(10.0) #accessing a function from this node
	#after this is compeleted...
	timer_end = true # now we're saying "oh ye you ran out of time"

func _process(_delta: float) -> void: # running every frame brochacho
	
	if already_left: # NEW: already leaving, stop checking
		return
	
	if garlic_collected >= 4: # the double equals is just an argument asking if it's the same, with "=" it'll give an error
		already_left = true
		if Global.minigames_done > 3: # we access a global script and see how many minigames have been compeleted
			go_to("res://minigame_2.tscn") # change current play scene into another, but you make your own finish screen in a later challenge, dont worry abt this rn
		else:
			go_to("res://minigame_2.tscn") # go back to the intermission scene
		return
	
	if timer_end: # if the timer does end...
		already_left = true
		Global.minigames_done -=1 #go back a minigame
		Global.lives -= 1 # lose ur lives
		go_to("res://ThemedTimer.tscn") # back to intermission
		

func garlic_collect() -> void: # cool function that you connect to those garlics
	garlic_collected = garlic_collected +1
	return

func go_to(path: String) -> void: # NEW: won't crash on scenes that dont exist yet
	if ResourceLoader.exists(path):
		get_tree().change_scene_to_file(path)
	else:
		print("scene doesn't exist yet: ", path)


func _on_diamonds_garlic_collected() -> void:
	garlic_collect()


func _on_diamonds_2_garlic_collected() -> void:
	garlic_collect()


func _on_diamonds_3_garlic_collected() -> void:
	garlic_collect()


func _on_diamonds_4_garlic_collected() -> void:
	garlic_collect()
