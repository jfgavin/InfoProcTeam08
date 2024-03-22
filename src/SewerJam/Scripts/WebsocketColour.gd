extends Control

var my_message: String
var client_id: int
var write_colour


func _ready() -> void:
	set_multiplayer_data.call_deferred()
	
func set_multiplayer_data():
	client_id = GDSync.get_client_id()

func _write_message():
	my_message = ""
	my_message += "colourset,"
	my_message += str(GDSync.get_player_data(client_id, "Username", "UnknownUsername"))
	my_message += ","
	my_message += str(write_colour)


func _on_colour_menu_set_colour(my_colour):
	write_colour = my_colour.to_html()
	_write_message()
	$Websocket.send_text(my_message)

