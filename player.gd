extends Area2D

signal hit

@export var speed = 400

var normal_speed = 400
var has_shield = false
var can_move = false
var last_powerup = ""


func _process(delta):

	$ShieldEffect.visible = has_shield

	if not get_parent().game_started:
		return


	var velocity = Vector2.ZERO


	if Input.is_action_pressed("move_right"):
		velocity.x += 1

	if Input.is_action_pressed("move_left"):
		velocity.x -= 1

	if Input.is_action_pressed("move_down"):
		velocity.y += 1

	if Input.is_action_pressed("move_up"):
		velocity.y -= 1


	if velocity.length() > 0:

		velocity = velocity.normalized() * speed

		$AnimatedSprite2D.play()

	else:

		$AnimatedSprite2D.stop()


	position += velocity * delta

	position = position.clamp(
		Vector2.ZERO,
		get_viewport_rect().size
	)


	if velocity.x != 0:

		$AnimatedSprite2D.animation = "walk"

		$AnimatedSprite2D.flip_v = false

		$AnimatedSprite2D.flip_h = velocity.x < 0


	elif velocity.y != 0:

		$AnimatedSprite2D.animation = "up"

		$AnimatedSprite2D.flip_v = velocity.y > 0



func _on_body_entered(body):

	var hud = get_parent().get_node("HUD")

	if not body.is_in_group("mobs"):
		return

	if has_shield:

		has_shield = false

		hud.clear_powerup_ui()

		return

	hud.clear_powerup_ui()

	hide()

	hit.emit()

	$CollisionShape2D.set_deferred(
		"disabled",
		true
	)



func _on_area_entered(area):

	if not area.is_in_group("powerups"):
		return


	print("Collected powerup")

	area.hide()

	area.get_node("CollisionShape2D").set_deferred(
		"disabled",
		true
	)


	area.queue_free()


	var powerups = [
		"freeze",
		"speed",
		"shield"
	]


	var chosen_power = powerups[
		randi() % powerups.size()
	]


	while chosen_power == last_powerup:

		chosen_power = powerups[
			randi() % powerups.size()
		]


	last_powerup = chosen_power


	print("Picked up:", chosen_power)


	var hud = get_parent().get_node("HUD")

	var main = get_parent()


	match chosen_power:


		"speed":

			hud.show_powerup(
				"Speed",
				5
			)

			speed = normal_speed + 200

			await get_tree().create_timer(5.0).timeout

			speed = normal_speed



		"freeze":

			hud.show_powerup(
				"Freeze",
				3
			)

			main.freeze_active = true

			get_tree().call_group(
				"mobs",
				"set_freeze",
				true
			)

			main.get_node("Mob_Timer").stop()


			await get_tree().create_timer(3.0).timeout


			main.freeze_active = false


			get_tree().call_group(
				"mobs",
				"set_freeze",
				false
			)


			main.get_node("Mob_Timer").start()



		"shield":

			hud.show_powerup(
				"Shield",
				15
			)

			has_shield = true

			await get_tree().create_timer(15.0).timeout

			has_shield = false



func start(pos):

	position = pos

	show()

	$CollisionShape2D.disabled = false
