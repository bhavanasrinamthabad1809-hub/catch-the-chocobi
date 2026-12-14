extends Area2D

func _physics_process(_delta):
	
	for body in get_overlapping_bodies():
		if body is CharacterBody2D:
			get_tree().call_deferred("reload_current_scene")


func _on_body_entered(_body):
	pass
