extends Camera3D

@export var smoothing_factor = 3.0
@export var target: RigidBody3D
var offset

func _ready():
	offset = global_transform.origin
	
func _process(delta):
	if target:
		
		# Calculate the desired position for the camera
		var target_position = target.global_transform.origin
		var current_position = global_transform.origin
		var desired_position = current_position.lerp(target_position + offset, smoothing_factor * delta)
		
		# Set the camera's position
		global_transform.origin = desired_position
		
		# Look at the target node
		look_at(target_position, Vector3(0, 1, 0))
