extends Node3D

var PLAYER_SCENE : PackedScene = load("res://Scenes/player_scene.tscn")
var clients

@onready var plat = $Spatial/Platform
@onready var plat_scale = plat.scale
@onready var websocket = $Client/Websocket
#@onready var timestamp = Time.get_date_string_from_system()

var timestamp: String

var fall_depth = -6

func _ready():
	clients = GDSync.get_all_clients()
	GDSync.expose_func(_respawn_all)
	GDSync.expose_func(_set_timestamp)
	if GDSync.is_host():
		timestamp = Time.get_datetime_string_from_system().replace(":","-")
		GDSync.call_func(_set_timestamp, [timestamp])
	#GDSync.set_lobby_tags("Time", Time.get_datetime_string_from_system())
	for _i in 5:
		websocket.send_text("game,"+str(timestamp)+","+str(GDSync.get_player_data(GDSync.get_client_id(), "Username", "UnknownUser")))

func _enter_tree():
#	Connect all relevant signals. Make sure to handle disconnects!
	GDSync.client_joined.connect(client_joined)
	GDSync.client_left.connect(client_left)
	GDSync.disconnected.connect(disconnected)
	
#	Add player models for all clients already ingame
	var i = 1
	for id in GDSync.get_all_clients():
		var my_pos: Vector3
		var my_rot: float
		if i == 1:
			my_pos = Vector3(0, 3, 8)
			my_rot = 0
		elif i == 2:
			my_pos = Vector3(0, 3, -8)
			my_rot = PI
		client_joined(id,my_pos, my_rot)
		i += 1

func disconnected():
	get_tree().change_scene_to_file("res://Menus/main_menu.tscn")

func client_joined(client_id : int, client_position : Vector3, client_rot : float):
#	Instantiate a player
	var player : Node3D = PLAYER_SCENE.instantiate()
#	Make the ID their name for easy identification
	player.name = str(client_id)
	print(str(client_id))
	print(str(client_position))
	print(str(client_rot))
	player.position = client_position
	player.rotate_y(client_rot)
	
	add_child(player)

	
#	Make sure to make the client the owner of their own player controller
	GDSync.set_gdsync_owner(player, client_id)

func client_left(client_id : int):
#	When a client leaves, delete their player controller
	var player_string : String = str(client_id)
	if has_node(player_string):
		get_node(player_string).queue_free()

func _process(delta):
	for id in clients:
		var player: Node3D = get_node(str(id)).get_node("Player")
		if player.global_position.y <= fall_depth:
			_respawn_all()
			GDSync.call_func(_respawn_all)

func _respawn_all():
	var i = 1
	plat.scale = plat_scale
	for id in clients:
		var player = get_node(str(id)).get_node("Player")
		if id == GDSync.get_client_id():
			if player.position.y > fall_depth:
				var score = GDSync.get_player_data(id, "Score", 0)
				score += 1
				websocket.send_text("score,"+str(score)+","+str(GDSync.get_player_data(id, "Username", "UnknownUser"))+","+str(timestamp))
				GDSync.set_player_data("Score", score)
		player.position = Vector3.ZERO
		player.linear_velocity = Vector3.ZERO
		player.angular_velocity = Vector3.ZERO
		
func _send_timestamp():
	for id in GDSync.get_all_clients():
		websocket.send_text("game," + "test5" +"," + str(GDSync.get_player_data(id, "Username", "")))

func _set_timestamp(input_time: String):
	timestamp = input_time
