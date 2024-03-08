extends Node3D

var peer = ENetMultiplayerPeer.new()
@export var player_scene: PackedScene
@export var port = 136
@onready var main_menu = $MainMenu
@onready var scoreboard = $"Scoreboard"


func _on_host_pressed():
	main_menu.hide()
	scoreboard.show()
	peer.create_server(port)
	multiplayer.multiplayer_peer = peer
	multiplayer.peer_connected.connect(_add_player)
	_add_player()
	
func _on_join_pressed():
	main_menu.hide()
	scoreboard.show()
	peer.create_client("localhost", port)
	multiplayer.multiplayer_peer = peer
	
func _add_player(id = 1):
	var player = player_scene.instantiate()
	#$Players.add_child(player, true)
	player.name = str(id)
	call_deferred("add_child",player)
	$Scoreboard/Scoreboard.addPlayerToScoreboard(player.name)
	
#func _del_player(id: int):
#	if not $Players.has_node(str(id)):
#		return
#	$Players.get_node(str(id)).queue_free()

