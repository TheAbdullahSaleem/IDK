extends CharacterBody3D
@onready var player: CharacterBody3D = $"."

const SPEED = 5.0
const JUMP_VELOCITY = 4.5
@onready var area_3d: Area3D = $Area3D
var bodies_in_area : Array[Node] = []
func _physics_process(delta: float) -> void:
	Globals.player_position = global_position
	for body in bodies_in_area:
		body.global_position = body.global_position.move_toward(global_position,10*delta)
	# Add the gravity.
	#if not is_on_floor():
		#velocity += get_gravity() * delta
	# Handle jump.
	#if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		#velocity.y = JUMP_VELOCITY
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector( "backward", "forward" ,"left", "right")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)
	move_and_slide()


func _on_area_3d_body_entered(body: Node3D) -> void:
	if (body.name != "floor" and body != player) and body not in bodies_in_area:
		bodies_in_area.append(body)
		

func _on_area_3d_body_exited(body: Node3D) -> void:
	if body in bodies_in_area:
		bodies_in_area.erase(body)


func _on_area_3d_2_body_entered(body: Node3D) -> void:
	if body.name != "floor" and body != player:
		body.queue_free()
