extends RigidBody3D

@export var rolling_force = 200
@export var jump_impulse = 10
@export var cam_smooth = 3.0
@export var cam: Camera3D
@export var f_contr: String
@export var b_contr: String
@export var l_contr: String
@export var r_contr: String
@export var j_contr: String
var respawn: Vector3
var offset: Vector3
var forward: Vector3
var right: Vector3

func _ready():
	$FloorCheck.set_as_top_level(true)
	respawn = global_transform.origin
	offset = cam.global_transform.origin - respawn
		
func cam_handler(delta):
	if cam:
		var cam_position = cam.global_transform.origin
		var player_position = global_transform.origin
		var desired_cam_position = cam_position.lerp(player_position + offset, cam_smooth * delta)
		
		# Set the camera's position
		cam.global_transform.origin = desired_cam_position
		
		# Look at the target node
		cam.look_at(player_position, Vector3(0, 1, 0))#
		

func get_cam_directions():
	forward = -cam.global_transform.basis.x.normalized()
	right = forward.cross(Vector3.UP)
	
func _physics_process(delta):
	$FloorCheck.global_transform.origin = global_transform.origin
	
	get_cam_directions()
	cam_handler(delta)

	if Input.is_action_pressed(f_contr):
		apply_torque(forward * rolling_force * delta)

	elif Input.is_action_pressed(b_contr):
		apply_torque(-forward * rolling_force * delta)
	
	if Input.is_action_pressed(l_contr):
		apply_torque(-right * rolling_force * delta)
		
	elif Input.is_action_pressed(r_contr):
		apply_torque(right * rolling_force * delta)

	var is_on_floor = $FloorCheck.is_colliding()
	if Input.is_action_just_pressed(j_contr) and is_on_floor:
		apply_central_impulse(Vector3.UP*jump_impulse* delta)
		
	if position.y < -10:
		get_tree().reload_current_scene()

func _on_area_3d_body_entered(body):
	if body is RigidBody3D:
		option_1(body)

func option_1(body):
	var bod_vel = body.get_linear_velocity()
	body.set_linear_velocity(2*get_linear_velocity())
	set_linear_velocity(bod_vel)
	
func option_2(body):
	body.apply_central_impulse(2*get_linear_velocity())
