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
@export var respawn_offset = 8
@export var respawn_height = 3
@export var camera_offset = 6

@onready var mesh = $PlayerMesh

var respawn: Vector3
var offset: Vector3
var forward: Vector3
var right: Vector3
var client_id: int
var analog_in: Vector2
var button: int
var button_pressed = false


func _ready() -> void:
	$FloorCheck.set_as_top_level(true)

	respawn = global_position
	offset = cam.global_position - respawn

	set_multiplayer_data.call_deferred()

func set_multiplayer_data():
	client_id = GDSync.get_client_id()#name.to_int()
	
#	Give the player model the color of this client
	if GDSync.is_gdsync_owner(self):
		mesh.get_active_material(0).albedo_color = GDSync.get_player_data(client_id, "Color", Color.WHITE)
	GDSync.set_player_data("Score", 0)

	
	
	

	
#	Display the username of this client
	#_username.text = GDSync.get_player_data(client_id, "Username", "Unkown")
	
#	Make sure to only display the username of OTHER players, not yourself
	#_username.visible = !GDSync.is_gdsync_owner(self)
	
func cam_handler(delta):
	if cam:
		var cam_position = cam.global_position
		var player_position = global_position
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
	$FloorCheck.global_position = global_position
	
	get_cam_directions()
	cam_handler(delta)
	_controls(delta)

func _controls(delta):
	
	if GDSync.is_gdsync_owner(self):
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
		

func _on_area_3d_body_entered(body):
	if body is RigidBody3D:
		option_2(body)

func option_1(body):
	var bod_vel = body.get_linear_velocity()
	body.set_linear_velocity(2*get_linear_velocity())
	set_linear_velocity(bod_vel)
	
func option_2(body):
	body.apply_central_impulse(3*get_linear_velocity())


func _on_client_received_controls(my_message):
	if GDSync.is_gdsync_owner(self):
		print(my_message)
		var split_message = my_message.split(",", true, 0)
		if !split_message[3].is_empty():
			analog_in.x = int(split_message[0])
			analog_in.y = int(split_message[1])
			button = int(split_message[2])
		print(str(analog_in))
		print(str(button))
	
	#if GDSync.is_gdsync_owner(self):
		#print(my_message)
		#var split_message = my_message.split(",", true, 0)
		#var tmp = int(split_message[0])
		#if tmp != 0: analog_in.x = tmp
		#tmp = int(split_message[1])
		#if tmp != 0: analog_in.y = tmp
		#button = int(split_message[2])
		#print(str(analog_in))
		#print(str(button))
	
#func _respawn_handler():
	#var client_list = GDSync.get_all_clients()
	#client_list.sort()
	#client_id = GDSync.get_client_id()
	#respawn = global_position
	#respawn_height = respawn.y
	#respawn_offset = respawn.z
	#var cam_offset = cam.position - respawn
	#print(client_list)
	#for _i in (client_list.size()):
		#if client_id == client_list[_i]:
			#print(_i)
#
			#if _i == 0:
				#print("I am client: " + str( client_list[_i]))
				#print("I am at index: " + str(_i))
				#print("Respawn: "+ str(respawn))
				#pass
			#elif _i == 1:
				#print("I am client: " + str( client_list[_i]))
				#print("I am at index: " + str(_i))

				#respawn = Vector3(0, respawn.y, -respawn.z)
				#rotate_y(PI)
				#cam.position.x *= -1
				#cam.position.z *= -1
				#cam.rotate_y(PI)
				#print("Respawn: "+ str(respawn))
			#elif _i == 2:
				#respawn.rotated(Vector3.UP, PI/2)
				#rotate_y(PI/2)
				#cam.position.rotated(Vector3.UP, PI/2)
				#cam.rotate_y(PI/2)
			#elif _i == 3:
				#respawn.rotated(Vector3.UP, 3*PI/2)
				#rotate_y(3*PI/2)
				#cam.position.rotated(Vector3.UP, 3*PI/2)
				#cam.rotate_y(3*PI/2)
#


