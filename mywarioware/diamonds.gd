extends Node2D

signal garlic_collected

func _ready() -> void:
	$Area2D.body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	print("touched by: ", body.name) # delete once it works
	if not visible:
		return
	if body is CharacterBody2D: # it's the player
		garlic_collected.emit()
		hide()
