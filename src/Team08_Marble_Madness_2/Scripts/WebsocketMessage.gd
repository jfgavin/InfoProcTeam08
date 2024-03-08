extends Control

func _on_websocket_text_received(peer, message):
	print("Text is " + message)

