extends Control

@export var PlayerMesh: MeshInstance3D
var client_id
signal set_colour

func _ready():
#	Make sure to handle disconnects!
	GDSync.disconnected.connect(disconnected)
	set_multiplayer_data.call_deferred()
	
func set_multiplayer_data():
	client_id = GDSync.get_client_id()
	%Color.color = GDSync.get_player_data(client_id, "Color", Color.WHITE)

func _on_back_pressed():
	get_tree().change_scene_to_file("res://Menus/login_menu.tscn")

func disconnected():
#	Diconnected. Jump back to main menu
	get_tree().change_scene_to_file("res://Menus/main_menu.tscn")

func _process(delta):
	PlayerMesh.get_active_material(0).albedo_color = %Color.color

func _on_continue_pressed():

	GDSync.set_player_data("Color", %Color.color)
	set_colour.emit(%Color.color)
	
	get_tree().change_scene_to_file("res://Menus/lobby_browsing_menu.tscn")
	
