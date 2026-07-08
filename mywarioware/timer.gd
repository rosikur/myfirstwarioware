extends Node2D
@onready var heartcontainer : HBoxContainer = $hearts  
@onready var hrt1 : TextureRect = $hearts/hardCoreHearts1
@onready var hrt2 : TextureRect = $hearts/hardCoreHearts2
@onready var hrt3 : TextureRect = $hearts/hardCoreHearts3
@onready var hrt4 : TextureRect = $hearts/hardCoreHearts4
@onready var hrt5 : TextureRect = $hearts/hardCoreHearts5
@onready var timer : RichTextLabel = $timer
var time
func _ready() -> void:
	await Timer(5.0)
	if Global.minigame_done < 3:
		Global.minigames_done = Global.minigames_done +1
		get_tree().change_scene_to_file("" +str(Global.minigames_done) +".tscn")
	else: get_tree().change_scene_to_file("res://node_2d.tscn")
func _process(delta:float) -> void:
	match Global.hearts: 
		4:
			hrt1.hide()
		3: 
			hrt1.hide()
			hrt2.hide()
		2:
			hrt1.hide()
			hrt2.hide()
			hrt3.hide()
		1:
			hrt1.hide()
			hrt2.hide()
			hrt3.hide()
			hrt4.hide()
		0:
			hearts.hide()
	timer.text = str(time)
func Timer(start_time: float):
	time = start_time
	while time > 0.0 :
		await wait (0.1)
		time -= 0.1 
	return 
func wait(seconds: float) -> void:
	await get_tree().create_timer(seconds).timeout

			
			

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
