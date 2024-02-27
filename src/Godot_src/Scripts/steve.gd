extends CharacterBody3D


@export var speed = 5
@export var jump_velocity = 4.5
@export var acceleration = 0.1
@export var deceleration = 0.2
@export var angular_acceleration = 2

# Get the gravity from the project settings to be synced with RigidBody nodes.
var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")
var movement_direction: Vector3
var curr_speed = 0


func latent_movement(del):
	handle_gravity(del)
	# Move
	
	var input_keys = Input.get_vector("KEY_S", "KEY_W", "KEY_D", "KEY_A")
	
	if input_keys.x:
		curr_speed = move_toward(curr_speed, speed * input_keys.x, acceleration)
	else:
		curr_speed = move_toward(curr_speed, 0, deceleration)
		
	
	rotation_degrees.y = lerp_angle(rotation_degrees.y, rotation_degrees.y + input_keys.y, angular_acceleration)
	movement_direction = Vector3(cos(rotation.y), 0, -sin(rotation.y))
	
	velocity += movement_direction
	velocity = curr_speed * movement_direction
	velocity.y = -gravity
	

#func handle_inputs():
Handle gravity

func handle_gravity(delta):
	
	gravity += 20 * delta
	
	if gravity > 0 and is_on_floor():
		
		gravity = 0
		
func _physics_process(delta):
	
	latent_movement(delta)
	#move_and_slide()
	
	
	
	for col_idx in get_slide_collision_count():
		var col := get_slide_collision(col_idx)
		if col.get_collider() is RigidBody3D:
			col.get_collider().apply_impulse(-col.get_normal() * curr_speed, col.get_position() - col.get_collider().global_position) 
