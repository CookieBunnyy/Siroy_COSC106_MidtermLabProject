extends Node

@export var meteor_scene: PackedScene
@export var mob_scene: PackedScene

var score
var game_started = false
var freeze_active = false

var play_area_size = Vector2.ZERO


func _ready():

	randomize()

	game_started = false

	$BGMusic.stop()

	play_area_size = get_viewport().get_visible_rect().size



func game_over():

	game_started = false

	$Player.can_move = false

	$Score_Timer.stop()
	$Mob_Timer.stop()
	$MeteorTimer.stop()

	$HUD.show_game_over()

	$DeathSound.play()

	$BGMusic.stop()



func new_game():

	game_started = true

	$Player.can_move = true

	get_tree().call_group("mobs", "queue_free")

	score = 0

	$Player.start($Start_Position.position)

	$Start_timer.start()

	$HUD.update_score(score)

	$HUD.show_message("Get Ready")

	$BGMusic.play()

	play_area_size = get_viewport().get_visible_rect().size

	$MeteorTimer.wait_time = randf_range(10.0, 30.0)
	$MeteorTimer.start()



func _on_score_timer_timeout():

	score += 1

	$HUD.update_score(score)

	var new_wait_time = 0.6 - (score * 0.004)

	$Mob_Timer.wait_time = clamp(
		new_wait_time,
		0.08,
		0.8
	)



func _on_start_timer_timeout():

	$Mob_Timer.start()

	$Score_Timer.start()



func _on_mob_timer_timeout():

	var mob = mob_scene.instantiate()

	if freeze_active:
		mob.set_freeze(true)

	var mob_spawn_location = $MobPath/MobSpawnLocation

	mob_spawn_location.progress_ratio = randf()

	var direction = mob_spawn_location.rotation + PI / 2

	mob.position = mob_spawn_location.position

	direction += randf_range(-PI / 4, PI / 4)

	mob.rotation = direction

	var min_speed = 150.0 + (score * 3)
	var max_speed = 200.0 + (score * 5)

	min_speed = clamp(min_speed, 150.0, 900.0)
	max_speed = clamp(max_speed, 200.0, 1200.0)

	var velocity = Vector2(
		randf_range(min_speed, max_speed),
		0.0
	)

	mob.linear_velocity = velocity.rotated(direction)

	var scale_factor = randf_range(0.3, 0.5)

	mob.get_node("AnimatedSprite2D").scale = Vector2(
		scale_factor,
		scale_factor
	)

	add_child(mob)



func _on_meteor_timer_timeout():

	var meteor = meteor_scene.instantiate()

	var spawn_location = $MobPath/MobSpawnLocation

	spawn_location.progress_ratio = randf()

	var direction = spawn_location.rotation + PI / 2

	meteor.position = spawn_location.position

	direction += randf_range(-PI / 4, PI / 4)

	meteor.rotation = direction

	var velocity = Vector2(
		randf_range(120.0, 150.0),
		0.0
	)

	meteor.velocity = velocity.rotated(direction)

	add_child(meteor)

	$MeteorTimer.wait_time = randf_range(10.0, 30.0)

	$MeteorTimer.start()



func _on_player_hit():

	game_over()
