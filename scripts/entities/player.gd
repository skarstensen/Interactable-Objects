extends CharacterBody3D

class_name Player

@export var vertical_look_range:int = 45

@export var speed:int = 5

var last_mouse_pos:Vector2 = Vector2.ZERO
var mouse_captured:bool

@onready
var interact:RayCast3D = $Camera3D/Interact

@onready
var camera:Camera3D = $Camera3D

var focusedObject:Interactable

func _ready():
	capture_mouse()


func _input(event):
	if (event is InputEventMouseMotion):
		last_mouse_pos = event.relative
		

func _physics_process(_delta):
	var movement_vector = Input.get_vector("player_strafe_left", "player_strafe_right", "player_forward", "player_back")
	
	# TODO - add sensitivity settings
	camera.rotation_degrees.x -= last_mouse_pos.y
	rotation_degrees.y -= last_mouse_pos.x
	
	camera.rotation_degrees.x = clamp(camera.rotation_degrees.x, -vertical_look_range, vertical_look_range)
	
	if (is_on_floor()):
		velocity = transform.basis * Vector3(movement_vector.x, 0, movement_vector.y) * speed
	
	move_and_slide()

	last_mouse_pos = Vector2.ZERO


func capture_mouse():
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	mouse_captured = true


func release_mouse():
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	mouse_captured = false


func _process(_delta):
	if (interact.is_colliding()):
		var object = interact.get_collider().get_parent()
		
		if (focusedObject != object):
			focusedObject = object
			focusedObject.toggleOutline()
			
			Messenger.SHOW_INTERACT_MESSAGE.emit(focusedObject.getInteractMessage(self))
	
	else:
		if (focusedObject != null):
			focusedObject.toggleOutline()
			Messenger.CLEAR_INTERACT_MESSAGE.emit()
			focusedObject = null


func _unhandled_key_input(_event):
	if (Input.is_action_just_pressed("use_object")):
		if (focusedObject != null):
			focusedObject.interact(self)
