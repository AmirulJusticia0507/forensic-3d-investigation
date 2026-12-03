extends CharacterBody3D

@export var walk_speed := 4.0
@export var mouse_sensitivity := 0.002

@onready var camera: Camera3D = $Camera3D
@onready var ray: RayCast3D = $Camera3D/InteractRay

var pitch := 0.0
var controls_locked := false


func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _unhandled_input(event: InputEvent) -> void:
	if controls_locked:
		return
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		rotate_y(-event.relative.x * mouse_sensitivity)
		pitch = clampf(pitch - event.relative.y * mouse_sensitivity, deg_to_rad(-80), deg_to_rad(80))
		camera.rotation.x = pitch
	if event.is_action_pressed("interact"):
		var evidence = get_focused_evidence()
		if evidence:
			evidence.interact()


func _physics_process(delta: float) -> void:
	if controls_locked:
		velocity = Vector3.ZERO
		return
	var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	velocity.x = direction.x * walk_speed
	velocity.z = direction.z * walk_speed
	if not is_on_floor():
		velocity.y -= 18.0 * delta
	else:
		velocity.y = 0.0
	move_and_slide()


func set_controls_locked(locked: bool) -> void:
	controls_locked = locked


func get_focused_evidence():
	if ray.is_colliding():
		var collider = ray.get_collider()
		if collider.is_in_group("evidence") and not collider.discovered:
			return collider
	return null
