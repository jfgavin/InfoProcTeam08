extends Node3D

var peer = ENetMultiplayerPeer.new()
@export var player_scene: PackedScene
@onready var main_menu = $Control

func _on_host_pressed():
	main_menu.hide()
	peer.create_server(135)
	multiplayer.multiplayer_peer = peer
	multiplayer.peer_connected.connect(_add_player)
	_add_player()
	
func _on_join_pressed():
	main_menu.hide()
	peer.create_client("localhost", 135)
	multiplayer.multiplayer_peer = peer
	
func _add_player(id = 1):
	var player = player_scene.instantiate()
	player.name = str(id)
	call_deferred("add_child",player)
	

