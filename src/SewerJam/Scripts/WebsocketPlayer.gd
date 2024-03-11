extends Control

@export var Player_Variables: Resource
var local_scores: Array
var controls: Vector2
var button: int

func _ready():
	local_scores = Player_Variables.score_values
	


func _on_websocket_text_received(peer, message):
	var split_message = message.split(",", true, 0)
	controls.x = split_message[0]
	controls.y = split_message[1]
	button = split_message[2]
	print("Data is " + message)
	
func _process(delta):
	#if(Player_Variables.score_values != local_scores):
	$Websocket.send_text(str(Player_Variables.time))
	
	print("SENDING")

