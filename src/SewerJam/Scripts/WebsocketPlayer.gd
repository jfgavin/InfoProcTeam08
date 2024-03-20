extends Control

@export var Player_Variables: Resource
var local_scores: Array
var controls: Vector2
var button: bool
var client_id
var timestamp: String

signal received_controls

func _ready():
	local_scores = Player_Variables.score_values
	#var time_str = GDSync.get_lobby_tag("Time", "-1")
	client_id = GDSync.get_client_id()
	#$Websocket.send_text("game,"+time_str)
	GDSync.expose_func(_set_timestamp)
	_set_multiplayer_data.call_deferred()
	
func _set_multiplayer_data():
	if GDSync.is_host():
		timestamp = Time.get_datetime_string_from_system()
		GDSync.call_func(_set_timestamp, [timestamp])
	
func _on_websocket_text_received(peer, message):
	received_controls.emit(message)

	GDSync.set_player_data("FPGA_in", message)
	


func _process(delta):
	#await get_tree().create_timer(1).timeout
	
	#$Websocket.send_text("score,"+str(GDSync.get_client_data(client_id, "Score", 0)))
	pass

func _set_timestamp(input_time: String):
	timestamp = input_time
