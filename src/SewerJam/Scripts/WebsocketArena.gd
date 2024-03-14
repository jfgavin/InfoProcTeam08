extends Control

var timestamp

func _ready():
	timestamp = Time.get_datetime_string_from_system()
	_send_timestamp.call_deferred()
	
func _send_timestamp():
	$Websocket.send_text("game," + timestamp )

func _on_websocket_text_received(peer, message):
	pass
func _process(delta):
	pass
