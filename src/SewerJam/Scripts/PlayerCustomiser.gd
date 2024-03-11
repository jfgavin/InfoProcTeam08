extends RigidBody3D

@export var rot_speed = 0.6

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	rotate_y(delta * rot_speed)
