extends Node

var http_request
	
func _on_request_completed(result, response_code, headers, body):
	# Handle successful response here
	print("Request completed successfully!")
	var json = JSON.parse_string(body.get_string_from_utf8())
	print("Response body:", body)

func _on_request_error(error):
	# Handle error here
	print("Error:", error)

func _on_continue_pressed():
	var http_request = HTTPRequest.new()
	add_child(http_request)
	#$HTTPRequest.url = "https://ec2-18-171-135-226.eu-west-2.compute.amazonaws.com:8080/test"
	# Send the request
	http_request.request_completed.connect(_on_request_completed)
	
	var data = {"username" : %Username.text, "password": %Password.text, "colour": str(%Color.color.to_rgba32()) }
	var json_data = JSON.stringify(data)
	var headers = ["Content-Type: application/json"]
	var response = http_request.request("https://ec2-18-171-135-226.eu-west-2.compute.amazonaws.com:8080/test")
	print(response)
