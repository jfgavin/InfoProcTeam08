extends Control

func _ready():
#	Make sure to handle disconnects!
	GDSync.disconnected.connect(disconnected)

func _on_back_pressed():
	GDSync.stop_multiplayer()

func disconnected():
#	Diconnected. Jump back to main menu
	get_tree().change_scene_to_file("res://Menus/main_menu.tscn")


func _on_continue_pressed():
	if %Username.text.length() == 0: return
	if %Password.text.length() == 0: return
	
#	Set the player's username so it may be displayed in lobbies and games.
	GDSync.set_player_username(%Username.text)
	GDSync.set_player_data("Password", %Password.text)
	
	

func _on_client_login_successful(my_colour):
	print(my_colour)
	GDSync.set_player_data("Color", my_colour)
	get_tree().change_scene_to_file("res://Menus/colour_menu.tscn")



func _on_override_pressed():
	GDSync.set_player_username("Unknown")
	GDSync.set_player_data("Password", "Unknown")
	GDSync.set_player_data("Color", Color.WHITE)
	get_tree().change_scene_to_file("res://Menus/colour_menu.tscn")
