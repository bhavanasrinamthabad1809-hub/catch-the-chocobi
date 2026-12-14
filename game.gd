extends Node2D

var score = 0
var total_pies = 0
var finished = false

@onready var score_label = $CanvasLayer/ScoreLabel
@onready var end_label = $CanvasLayer/EndLabel
@onready var player = $shinchan

func _ready():
	end_label.visible = false
	for thing in get_children():
		if thing.has_signal("collected"):
			total_pies += 1
			thing.collected.connect(_on_pie_collected)
		if thing.has_signal("reached"):
			thing.reached.connect(_on_finish)
	update_score()

func _process(_delta):
	# Falling off the world means out
	if player.position.y > 1500 and not finished:
		get_tree().reload_current_scene()

func update_score():
	score_label.text = "Choco Pies: " + str(score) + " / " + str(total_pies)

func _on_pie_collected():
	score += 1
	update_score()

func _on_finish():
	if finished:
		return
	finished = true
	player.set_physics_process(false)   # Shinchan stops running

	var message = ""
	if score == total_pies:
		message = "Woohoo! I got every single Choco Pie!\nShe's going to love me!"
	elif score >= total_pies / 2:
		message = "Yummy! I brought her " + str(score) + " Choco Pies!\nNot bad, right?"
	else:
		message = "Only " + str(score) + " Choco Pies...\nI'll do better next time!"

	end_label.text = message + "\n\nPress SPACE to play again"
	end_label.visible = true

func _input(event):
	if finished and event.is_action_pressed("jump"):
		get_tree().reload_current_scene()
