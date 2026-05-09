extends RigidBody2D

var frozen = false
var saved_velocity = Vector2.ZERO

func _ready():

	var mob_types = $AnimatedSprite2D.sprite_frames.get_animation_names()
	$AnimatedSprite2D.play(mob_types[randi() % mob_types.size()])

func _physics_process(delta):

	if frozen:

		if linear_velocity != Vector2.ZERO:
			saved_velocity = linear_velocity

		linear_velocity = Vector2.ZERO

		$AnimatedSprite2D.pause()

	else:

		if linear_velocity == Vector2.ZERO:
			linear_velocity = saved_velocity

		$AnimatedSprite2D.play()



func set_freeze(value):

	frozen = value



func _on_visible_on_screen_notifier_2d_screen_exited():
	queue_free()
