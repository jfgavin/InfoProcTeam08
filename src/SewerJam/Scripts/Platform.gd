extends StaticBody3D

@export var start_scale = 1.2
@export var shrink_rate = 0.05
@export var Player_Variables: Resource
# Called when the node enters the scene tree for the first time.
func set_init_scale():
	scale.x = start_scale
	scale.z = start_scale
	

func _ready():
	set_init_scale()
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if scale.x >= 0:
			scale.x -= shrink_rate*delta
			scale.z -= shrink_rate*delta
	
	if Player_Variables.respawn == true:
		_reset_plat_scale()
		Player_Variables.respawn = false
	


func _reset_plat_scale():
	set_init_scale()
	await get_tree().create_timer(2).timeout
