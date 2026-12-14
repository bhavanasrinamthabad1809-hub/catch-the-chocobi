extends Node2D

var dead = false

func _ready():
	
	for thing in get_children():
		if thing.has_signal("hit"):
			thing.hit.connect(_on_hit)

func _process(_delta):
	
	if $shinchan.position.y > 1500:
		_on_hit()

func _on_hit():
	if dead:
		return
	dead = true
	get_tree().call_deferred("reload_current_scene")
