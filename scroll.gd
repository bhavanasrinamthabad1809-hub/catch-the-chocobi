extends Area2D

var speed = 400.0

func _ready():
	body_entered.connect(_on_body_entered)

func _process(delta):
	position.x -= speed * delta
	if position.x < -150:
		queue_free()   

func _on_body_entered(body):
	if body.is_in_group("player"):
		touched()
		

func touched():
	pass
