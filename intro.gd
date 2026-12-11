extends Control

const LINES = [
	"Hi! I'm Shinchan! I'm her favorite cartoon in the whole world!",
	"And you know what I love the most? Choco Pie!",
	"She loves Choco Pie too, so she gave me a challenge...",
	"Bring her as many Choco Pies as I can!",
	"But watch out for the Capsicum and Spinach. Yuck!",
	"It's in your hands now. Help me get as many Choco Pies as possible!",
]

var index = 0
var typing = false
var tween: Tween

@onready var label = $Label
@onready var hint = $HintLabel

func _ready():
	show_line()

func show_line():
	label.text = LINES[index]
	label.visible_ratio = 0.0   
	hint.visible = false
	typing = true

	tween = create_tween()
	tween.tween_property(label, "visible_ratio", 1.0, LINES[index].length() * 0.04)
	tween.finished.connect(_on_line_finished)

func _on_line_finished():
	typing = false
	hint.visible = true

func _input(event):
	if event.is_action_pressed("jump"):   
		if typing:
			
			tween.kill()
			label.visible_ratio = 1.0
			_on_line_finished()
		else:
			index += 1
			if index >= LINES.size():
				get_tree().change_scene_to_file("res://Main.tscn")
			else:
				show_line()
