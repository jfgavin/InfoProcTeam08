extends Node

# temporary vars for testing. delete in final game
var playerLabelAdded = false
var time_from_startup = 0

var score_labels = {}

@export var PlayerUsernames : HBoxContainer
@export var PlayerScores : HBoxContainer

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
	
	PlayerUsernames.add_child(createLabel(playerUsername))
	
	# Add player score label
	var scoreLabel = createLabel("0")
	PlayerScores.add_child(scoreLabel)
	
	# Add score label to score_labels dictionary
	score_labels[playerUsername] = scoreLabel
	
	# ----- Update playerCount
	playerLabelAdded = true
	
func incrementScore(playerUsername : String):
	var score = int(score_labels[playerUsername].text)
	score = score + 1
	score_labels[playerUsername].text = str(score)
	
func _process(delta):
	time_from_startup += delta
	# print(str(delta)  + "  "  + str(time_from_startup))
	
	#if (time_from_startup > 1.5 && !playerLabelAdded):
		#print("ADDING PLAYER TO SCOREBOARD...")
		#addPlayerToScoreboard("p")
		#print("ADDED PLAYER TO SCOREBOARD")	
		#
	#if (playerLabelAdded):
		#incrementScore("p")

	

	
