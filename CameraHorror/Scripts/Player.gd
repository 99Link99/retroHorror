extends CharacterBody3D

@onready var camera_one = $"../Cameras/Camera3D"
@onready var camera = $Head/SpringArm3D/Camera3D
@onready var animation_player = $AnimationPlayer

const SPEED = 4.0
const JUMP_VELOCITY = 4.5

var v = Vector3()
var aimerCollide = false

# Get the gravity from the project settings to be synced with RigidBody nodes.
var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")


func _physics_process(delta):
	
	# Add the gravity.
	if not is_on_floor():
		velocity.y -= gravity * delta
	
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var direction = (camera_one.transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	var directionTwo = (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	
	self.rotation_degrees.y = v.y
	
	if Input.is_action_just_pressed("e"):
		animation_player.play("camera_aim")
	if Input.is_action_just_released("e"):
		animation_player.play_backwards("camera_aim")
	
	if directionTwo and Input.is_action_pressed("e"):
		velocity.x = directionTwo.x * SPEED
		velocity.z = directionTwo.z * SPEED
	if direction and not Input.is_action_pressed("e"):
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()


func _on_area_3d_body_entered(body):
	aimerCollide = true
	print("true")




func _on_area_3d_body_exited(body):
	aimerCollide = false
	print("false")
