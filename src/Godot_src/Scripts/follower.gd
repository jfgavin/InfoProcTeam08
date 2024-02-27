extends Camera3D

@export var lerp_speed = 3.0
@export var target: RigidBody3D
@export var dist_height: Vector2
var offset: Vector3

func _ready():
	set_as_top_level(true)
	offset = Vector3(dist_height.x, dist_height.y, 0)

func _physics_process(delta):
	if !target:
		return
	var vel_direc = target.linear_velocity.normalized()
	var new_offset = -vel_direc * dist_height.x
	new_offset.y = dist_height.y
	
	offset = (offset + new_offset)/2
	
	var target_pos = target.get_global_transform().origin
	var pos = offset + target_pos
	var up = Vector3(0, 1, 0)
	
	look_at_from_position(pos, target_pos, up)
	#set_global_transform(Transform3D(get_global_transform().basis, target.get_global_transform().origin + offset))
	#look_at(target.global_transform.origin, target.transform.basis.y)
