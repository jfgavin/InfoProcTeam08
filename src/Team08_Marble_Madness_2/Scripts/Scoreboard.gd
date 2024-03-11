extends Node

# temporary vars for testing. delete in final game
var playerLabelAdded = false
var time_from_startup = 0

var score_labels = {}

var client_ids: Array
var client_usernames: Array

@export var PlayerUsernames : HBoxContainer
@export var PlayerScores : HBoxContainer

func _ready():
	# Get all client IDs and put in client_ids
	client_ids = GDSync.get_all_clients()
	
	# Get all usernames and place them in client_usernames
	for _i in client_ids:
		client_usernames.append(GDSync.get_player_data(client_ids[_i], "Username", "USERNAME NOT FOUND"))
		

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
	
func setScore(playerUsername : String, score : int):
	score_labels[playerUsername].text = str(score)
	
func _process(delta):
	# Get each score from server and update scoreboard text accordingly
	for _i in client_ids:
		var score = GDSync.get_player_data(client_ids[_i], "Score", "SCORE NOT FOUND")
		setScore(client_usernames[_i], score)
		
