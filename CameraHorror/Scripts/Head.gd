extends Node3D

var v = Vector3()
var sns = 0.12


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	
	
	self.rotation_degrees.x = v.x
	
	$"..".rotation_degrees.y = v.y

func _input(event):
	if event is InputEventMouseMotion and Input.is_action_pressed("e"):
		v.y -= (event.relative.x * sns)
		v.x -= (event.relative.y * sns)
		v.x = clamp(v.x, -40, 40)
