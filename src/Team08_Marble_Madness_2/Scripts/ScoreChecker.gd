extends Label

@export var Player_Variables: Resource
var label_name: String
var score_index = -1
# Called when the node enters the scene tree for the first time.
func _ready():
	label_name = get_parent().name

	#for n in range(Player_Variables.score_names.size()):
		#if  label_name == Player_Variables.score_names[n]:
			#score_index = n
		

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	#if(Player_Variables.score_names):
		#print(Player_Variables.score_names)
		#set_text(str(Player_Variables.score_values[score_index]))
		pass
