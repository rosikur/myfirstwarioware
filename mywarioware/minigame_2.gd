extends Node2D
@onready var themed_timer: Node2D = $ThemedTimer

var buttons_pressed := 0
var timer_end = false
var already_left = false # stops _process retrying the scene change every frame

func _ready() -> void:
	await themed_timer.Timer(12.0)
	#after this is completed...
	timer_end = true 


func _process(_delta: float) -> void:
	if already_left: # already on our way out
		return
	
	if buttons_pressed >= 7:
		leave("res://lose.tscn" if Global.minigames_done > 2 else "res://winscene.tscn") 
		return
	
	if timer_end:
		Global.lives -= 1
		Global.minigames_done -= 1
		leave("res://lose.tscn")


func leave(path: String) -> void:
	already_left = true
	set_process(false) # godot stops calling _process entirely - no more spam
	if ResourceLoader.exists(path):
		get_tree().change_scene_to_file(path)
	else:
		print("MISSING SCENE: ", path)
