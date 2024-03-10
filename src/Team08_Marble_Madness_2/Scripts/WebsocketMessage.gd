extends Control

@export var Player_Variables: Resource
var local_scores: Array

func _ready():
	local_scores = Player_Variables.score_values
	


func _on_websocket_text_received(peer, message):
	
	print("Text is " + message)
	
func _process(delta):
	#if(Player_Variables.score_values != local_scores):
	$Websocket.send_text(str(Player_Variables.time))
	
	print("SENDING")
