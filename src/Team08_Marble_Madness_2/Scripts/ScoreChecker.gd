extends Label

@export var Player_Variables: Resource

# Called when the node enters the scene tree for the first time.
func _ready():
	pass
	#for n in range(Player_Variables.score_names.size()):
		#if  label_name == Player_Variables.score_names[n]:
			#score_index = n
		

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	set_text(str(Player_Variables.score_values[0]))
