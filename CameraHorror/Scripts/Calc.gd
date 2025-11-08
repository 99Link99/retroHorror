extends Node3D

@onready var player = $"../Player"
@onready var camera = $"../Cameras/Camera3D"

var doorOne = false
var sectionTwo = false
var cageOne = false
var backDoor = false
var gladosActive = false
var spaceHallwayCamera = false
var firstTest = false
var boxTester = false
var spaceBoots = false
var shootingRange = false
var shootingRangeTwo = false

var spaceBootsActiveOne = false

var v = Vector3()
var sns = 0.12

# Called when the node enters the scene tree for the first time.
func _ready():
	$"../SpaceBootsPlayer".visible = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if doorOne == true and Input.is_action_just_pressed("ui_accept"):
		print("yahoo")
		$"../Player".position = Vector3(0, 1, -8)
		$"../AnimationPlayer".play("cameraTwoMover")
	
	if cageOne == true and Input.is_action_just_pressed("ui_accept"):
		sectionTwo = false
		$"../AnimationPlayer".play("cageOne")
	
	if backDoor == true and Input.is_action_just_pressed("ui_accept"):
		$"../Player".position = Vector3(0, 1, -28)
		$"../AnimationPlayer".play("backDoor")
	
	if sectionTwo == true:
		$"../Cameras/Camera3D".position.z = $"../Player".position.z + 4.25
	
	if gladosActive == true and Input.is_action_just_pressed("ui_accept"):
		pass
	
	if spaceHallwayCamera == true:
		$"../Cameras/Camera3D".position.z = $"../Player".position.z - 4.25
		$"../Cameras/Camera3D".rotation.y = deg_to_rad(90)
		$"../Cameras/Camera3D".rotation.x = deg_to_rad(-20)
		print($"../Cameras/Camera3D".position)
	
	if firstTest == true:
		$"../Cameras/Camera3D".rotation.y = deg_to_rad(43.2)
		$"../Cameras/Camera3D".rotation.x = deg_to_rad(-23.9)
	
	if boxTester == true and spaceBoots == true and Input.is_action_just_pressed("ui_accept"):
		print("yeah we're doing this")
		firstTest = false
		spaceBootsActiveOne = true
		player.visible = false
		$"../SpaceBootsPlayer".visible = true
	
	if spaceBootsActiveOne == true:
		#for the second part rotation is x: -60, y: 0, z: 0
		
		$"../Cameras/Camera3D".position = Vector3(-20, 9, -13)
		$"../Cameras/Camera3D".rotation.x = deg_to_rad(-75)
		$"../Cameras/Camera3D".rotation.y = deg_to_rad(-90)
		$"../Cameras/Camera3D".rotation.z = deg_to_rad(0)
		
		print(rad_to_deg($"../Cameras/Camera3D".rotation.x))
		print(rad_to_deg($"../Cameras/Camera3D".rotation.y))
		print(rad_to_deg($"../Cameras/Camera3D".rotation.z))
	 
	if shootingRange == true:
		$"../Cameras/Camera3D".position = Vector3(-18, 5.5, -26)
		$"../Cameras/Camera3D".rotation.x = deg_to_rad(-41.3)
		$"../Cameras/Camera3D".rotation.y = deg_to_rad(-54.6)
		$"../Cameras/Camera3D".rotation.z = deg_to_rad(3.6)
	
	if $"../SpaceBootsPlayer".goingUp == true and Input.is_action_just_pressed("ui_down"):
		#play the animation
		shootingRange = false
		shootingRangeTwo = true
		$"../AnimationPlayer".play("super_camera_mover_boots")
	
	if shootingRangeTwo == true:
		$"../SpaceBootsPlayer".goingUp = false
		camera.position.x = -20
		camera.position.y = 9
		camera.position.z = -11
		camera.rotation.x = deg_to_rad(-60)
		camera.rotation.y = 0
		camera.rotation.z = 0
	
	if Input.is_action_pressed("e"):
		camera.current = false
		player.camera.current = true
		
		#camera.rotation = player.rotation
		shootingRange = false
		#$"../Cameras/Camera3D".position = lerp($"../Cameras/Camera3D".position, Vector3(player.position.x + 2, player.position.y + 1, player.position.z), 1.5 * delta)
	if Input.is_action_just_released("e"):
		camera.current = true
		player.camera.current = false
		
		

func _input(event):
	pass


func _on_area_3d_body_entered(body):
	if body.name == "Player":
		doorOne = true


func _on_area_3d_body_exited(body):
	if body.name == "Player":
		doorOne = false


func _on_area_3d_2_body_entered(body):
	if body.name == "Player":
		sectionTwo = true

func _on_area_3d_2_body_exited(body):
	if body.name == "Player":
		sectionTwo = false

func _on_cage_one_body_entered(body):
	if body.name == "Player":
		cageOne = true

func _on_cage_one_body_exited(body):
	if body.name == "Player":
		cageOne = false

func _on_hallway_back_door_body_entered(body):
	if body.name == "Player":
		backDoor = true


func _on_hallway_back_door_body_exited(body):
	if body.name == "Player":
		backDoor = false

func _on_glados_button_body_entered(body):
	if body.name == "Player":
		gladosActive = true

func _on_glados_button_body_exited(body):
	if body.name == "Player":
		gladosActive = false


func _on_space_hallway_camera_changer_body_entered(body):
	if body.name == "Player":
		$"../Cameras/Camera3D".position = Vector3(-10, 3.5, -42)
		spaceHallwayCamera = true


func _on_space_hallway_camera_changer_body_exited(body):
	if body.name == "Player":
		spaceHallwayCamera = false


func _on_first_test_body_entered(body):
	if body.name == "Player":
		firstTest = true
		$"../Cameras/Camera3D".position = Vector3(-6.5, 4.5, -10)


func _on_first_test_body_exited(body):
	if body.name == "Player":
		firstTest = false


func _on_first_box_tester_body_entered(body):
	boxTester = true

func _on_first_box_tester_body_exited(body):
	boxTester = false


func _on_space_boots_area_body_entered(body):
	if body.name == "Player":
		spaceBoots = true


func _on_shooting_range_body_entered(body):
	if body.name == "Player":
		shootingRange = true


func _on_shooting_range_body_exited(body):
	if body.name == "Player":
		shootingRange = false
