extends RigidBody3D

@export var rolling_force = 400
@export var jump_impulse = 100
@export var cam_smooth = 3.0
@export var cam: Camera3D
@export var f_contr: String
@export var b_contr: String
@export var l_contr: String
@export var r_contr: String
@export var j_contr: String
@export var Player_Variables: Resource
@export var analog_mag = 255

@onready var mesh = $PlayerMesh

var respawn: Vector3
var offset: Vector3
var forward: Vector3
var right: Vector3
var client_id: int
var rot_angle = 0
var analog_in: Vector2
var button: int
var button_pressed = false

func _ready() -> void:
	$FloorCheck.set_as_top_level(true)
	respawn = global_transform.origin
	offset = cam.global_transform.origin - respawn
	
	set_multiplayer_data.call_deferred()

func set_multiplayer_data():
	client_id = GDSync.get_client_id()#name.to_int()
	
#	Give the player model the color of this client
	mesh.get_active_material(0).albedo_color = GDSync.get_player_data(client_id, "Color", Color.WHITE)
	GDSync.set_player_data("Score", 0)
	_respawn_pos()

	
#	Display the username of this client
	#_username.text = GDSync.get_player_data(client_id, "Username", "Unkown")
	
#	Make sure to only display the username of OTHER players, not yourself
	#_username.visible = !GDSync.is_gdsync_owner(self)
	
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
	if !GDSync.is_gdsync_owner(self): return
	$FloorCheck.global_transform.origin = global_transform.origin
	
	get_cam_directions()
	cam_handler(delta)

	var is_on_floor = $FloorCheck.is_colliding()
	
	if Input.is_action_pressed(f_contr):
		apply_torque(forward * rolling_force * delta)

	elif Input.is_action_pressed(b_contr):
		apply_torque(-forward * rolling_force * delta)

	if Input.is_action_pressed(l_contr):
		apply_torque(-right * rolling_force * delta)
	
	elif Input.is_action_pressed(r_contr):
		apply_torque(right * rolling_force * delta)
		
	if Input.is_action_just_pressed(j_contr) and is_on_floor:
		apply_central_impulse(Vector3.UP*jump_impulse* delta)
	

	apply_torque(-forward * rolling_force * analog_in.y * delta / analog_mag)
	apply_torque(-right * rolling_force * analog_in.x * delta / analog_mag)
	if button == 1 and is_on_floor:
		apply_central_impulse(Vector3.UP * jump_impulse * delta)
		
	if position.y < -10:
		if Player_Variables.respawn == false:
			var score = GDSync.get_player_data(client_id, "Score", 0)
			score += 1
			GDSync.set_player_data("Score", score)
			Player_Variables.respawn = true
		
		
	if Player_Variables.respawn == true:
		await get_tree().create_timer(0.2).timeout
		#print(name + " loses...")
		
		linear_velocity = Vector3.ZERO
		angular_velocity = Vector3.ZERO
		_respawn_pos()
		Player_Variables.respawn = false

func _on_area_3d_body_entered(body):
	if body is RigidBody3D:
		option_2(body)

func option_1(body):
	var bod_vel = body.get_linear_velocity()
	body.set_linear_velocity(2*get_linear_velocity())
	set_linear_velocity(bod_vel)
	
func option_2(body):
	body.apply_central_impulse(3*get_linear_velocity())

func _respawn_pos():
	var client_list = GDSync.get_all_clients()
	var client_number = client_list.size()
	rot_angle = 2*PI / client_number
	for _i in client_number:
		if client_id == client_list[_i]:
			rot_angle *= _i
			_rot_around_origin()

			
func _rot_around_origin():
	var rotation_point = Vector3.ZERO
	var distance_from_point = respawn.dot(Vector3(1, 1, 1))
	# set the position to the point
	global_position = rotation_point
	# offset using the rotation
	global_position += Vector3(sin(rot_angle) * distance_from_point, respawn.y, cos(rot_angle) * distance_from_point) 
	# rotate
	rotate_y(rot_angle)




func _on_client_received_controls(my_message):

	var split_message = my_message.split(",", true, 0)
	analog_in.x = int(split_message[0])
	analog_in.y = int(split_message[1])
	button = int(split_message[2])
	
