extends StaticBody3D

@export var start_scale = 1.2
@export var shrink_rate = 0.05
# Called when the node enters the scene tree for the first time.
func _ready():
	scale.x = start_scale
	
	scale.z = start_scale
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	scale.x -= shrink_rate*delta
	scale.z -= shrink_rate*delta
