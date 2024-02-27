extends RigidBody3D

@export var rolling_force = 40
@export var jump_impulse = 1000

func _ready():
	$FloorCheck.set_as_top_level(true)

func _physics_process(delta):
	$FloorCheck.global_transform.origin = global_transform.origin
	
	if Input.is_action_pressed("KEY_W"):
		angular_velocity.x -= rolling_force*delta
	elif Input.is_action_pressed("KEY_S"):
		angular_velocity.x += rolling_force*delta
	if Input.is_action_pressed("KEY_A"):
		angular_velocity.z += rolling_force*delta
	elif Input.is_action_pressed("KEY_D"):
		angular_velocity.z -= rolling_force*delta

	var is_on_floor = $FloorCheck.is_colliding()
	if Input.is_action_just_pressed("SPACEBAR") and is_on_floor:
		apply_central_impulse(Vector3.UP*jump_impulse)
