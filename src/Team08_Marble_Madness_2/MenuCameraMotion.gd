extends Camera3D
@export var rotSpeed: float

# Called when the node enters the scene tree for the first time.
func _ready():
	rotate_x(0.5)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	rotate_y(delta * rotSpeed)
