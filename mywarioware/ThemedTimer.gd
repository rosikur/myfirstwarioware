extends Node2D
@onready var timer: RichTextLabel = %timer #literally just the richlabeltext

signal finished # lets whoever started the timer know it hit 0

var time : float
var counting : bool = false # only tick down while a countdown is actually running

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if counting:
		time = max(time - delta, 0.0) # delta is the REAL elapsed time, so no drift
		if time == 0.0: # max() means we land on exactly 0.0, never below
			counting = false
			finished.emit()
	timer.text = "%.1f" % time # always one decimal: "9.0", not "9"

func Timer(start_time: float): # same name + signature the guide uses
	# we want the timer to go down, and when it reaches 0 it tells whoever
	# started it, so THEY can transition to the next scene
	time = max(start_time, 0.0)
	
	if time == 0.0: # nothing to count, but stay awaitable
		await get_tree().process_frame
		finished.emit()
		return
	
	counting = true
	await finished # so callers can still write: await $Timer.Timer(10.0)
	return

func wait(seconds: float) -> void: # write this simple function out for wait!
	await get_tree().create_timer(seconds).timeout # makes u wait
