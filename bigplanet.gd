extends ParallaxLayer

const move_speed = -1.6


func _process(delta):
	self.motion_offset.x += move_speed * delta
