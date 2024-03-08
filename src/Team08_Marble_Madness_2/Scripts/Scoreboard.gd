extends Node

var playerCount = true

var time_from_startup = 0

func createLabel(labelText: String) -> Label:
	var label = Label.new()
	
	# Set label text
	label.text = labelText
	
	# Set Text Alignment to Center on horizontal and vertical axes
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.vertical_alignment  = VERTICAL_ALIGNMENT_CENTER
	
	# Set "Layout > Container Sizing" to fill and expand on horizontal axis
	label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	
	# Set "Layout > Container Sizing" to fill on vertical axis
	label.size_flags_vertical = Control.SIZE_FILL
	
	return label

func addPlayerToScoreboard(playerUsername: String):
	# Add player title label
	get_node("/root/Main/Control/Scoreboard/PlayerUsernames").add_child(createLabel(playerUsername))
	
	# Add player score label
	get_node("/root/Main/Control/Scoreboard/PlayerScores").add_child(createLabel("0"))
	
	# Update playerCount
	playerCount = false
	
func _process(delta):
	time_from_startup += delta
	# print(str(delta)  + "  "  + str(time_from_startup))
	
	if (time_from_startup < 1.5 || !playerCount):
		return	

	print("ADDING PLAYER TO SCOREBOARD...")
	addPlayerToScoreboard("p")
	print("ADDED PLAYER TO SCOREBOARD")
	
