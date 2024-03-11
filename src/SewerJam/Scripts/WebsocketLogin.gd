extends Control

var my_message: String
var client_id: int
signal login_successful

func _ready() -> void:
	set_multiplayer_data.call_deferred()
	
func set_multiplayer_data():
	client_id = GDSync.get_client_id()

func _write_message():
	my_message = ""
	my_message += "auth,"
	my_message += str(GDSync.get_player_data(client_id, "Username", "UnknownUsername"))
	my_message += ","
	my_message += str(GDSync.get_player_data(client_id, "Password", "UnknownPassword"))
	my_message += ","
	my_message += str((GDSync.get_player_data(client_id, "Color", Color.WHITE)).to_html())

func _on_continue_pressed():
	_write_message()
	$Websocket.send_text(my_message)


func _on_websocket_text_received(peer, message):
	if message != "false":
		login_successful.emit(message)
	
