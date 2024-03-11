extends Control

@export var Player_Variables: Resource
var local_scores: Array
var controls: Vector2
var button: bool
signal received_controls

func _ready():
	local_scores = Player_Variables.score_values
	


func _on_websocket_text_received(peer, message):
	received_controls.emit(message)


