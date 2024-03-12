extends Node3D

var PLAYER_SCENE : PackedScene = load("res://Scenes/player_scene.tscn")
var clients

@onready var plat = get_node("Spatial/Platform")
var plat_scale


func _ready():
	clients = GDSync.get_all_clients()
	plat_scale = plat.scale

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
		var player_parent: Node3D = get_node(str(id))
		var player: RigidBody3D = player_parent.get_node("Player")
		print(str(player.global_position))
		if player.global_position.y <= -6:
			_respawn_all()

func _respawn_all():
	var i = 1
	plat.scale = plat_scale
	for id in clients:
		var player = get_node(str(id)).get_node("Player")
		player.position = Vector3.ZERO
		
