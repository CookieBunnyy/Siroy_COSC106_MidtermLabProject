extends CanvasLayer


signal start_game

func show_message(text):
	$Message.text = text
	$Message.show()
	$MessageTimer.start()
	
	
func show_game_over():
	show_message("Game Over")
	await $MessageTimer.timeout
	
	$Message.text = "Dodge the Creeps!"
	$Message.show()
	
	await get_tree().create_timer(1.0).timeout
	$StartButton.show()
	
func update_score(score):
	$ScoreLabel.text = str(score)
	
func _on_start_button_pressed():
	$StartButton.hide()
	start_game.emit()
	
	
func _on_message_timer_timeout():
	$Message.hide()
	
func show_powerup(powerup_name, duration):

	$Powerups.text = "Power-Up: " + powerup_name

	$PowerupPopup.text = powerup_name

	match powerup_name:

		"Freeze":

			$PowerupPopup.modulate = Color(0.5, 0.9, 1.0)

			$Powerups.modulate = Color(0.5, 0.9, 1.0)

		"Shield":

			$PowerupPopup.modulate = Color(0.3, 1.0, 0.3)

			$Powerups.modulate = Color(0.3, 1.0, 0.3)

		"Speed":

			$PowerupPopup.modulate = Color(1.0, 0.902, 0.145, 1.0)

			$Powerups.modulate = Color(1.0, 0.9, 0.2)


	$PowerupPopup.show()

	hide_popup_after_delay()


	for i in range(duration, 0, -1):

		$PowerupsTimer.text = str(i) + "s"

		await get_tree().create_timer(1.0).timeout


	$Powerups.text = ""

	$PowerupsTimer.text = ""



func hide_popup_after_delay():

	await get_tree().create_timer(2.0).timeout

	$PowerupPopup.hide()


func clear_powerup_ui():

	$Powerups.text = ""

	$PowerupsTimer.text = ""

	$PowerupPopup.hide()
