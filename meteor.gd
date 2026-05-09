extends Area2D

var velocity = Vector2.ZERO

func _ready():

	var meteor_types = $AnimatedSprite2D.sprite_frames.get_animation_names()
	$AnimatedSprite2D.play(meteor_types[randi() % meteor_types.size()])


func _process(delta):

	position += velocity * delta


func _on_visible_on_screen_notifier_2d_screen_exited():
	queue_free()
