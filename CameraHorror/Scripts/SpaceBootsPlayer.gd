extends CharacterBody3D

var goingUp = false

const SPEED = 5.0
const JUMP_VELOCITY = 4.5

# Get the gravity from the project settings to be synced with RigidBody nodes.
var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")


func _physics_process(delta):
	# Add the gravity.
	if not is_on_floor():
		velocity.y -= gravity * delta
		
		
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	if Input.is_action_pressed("ui_left"):
		velocity.z = -SPEED
	elif Input.is_action_pressed("ui_right"):
		velocity.z = SPEED
	else:
		velocity.z = 0
	
	if Input.is_action_just_pressed("ui_down") and visible == true:
		goingUp = true
	#if Input.is_action_just_released("ui_down"):
		#goingUp = false
	move_and_slide()
