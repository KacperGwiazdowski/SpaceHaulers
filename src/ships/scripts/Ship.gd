extends RigidBody2D
class_name Ship

signal ship_destroyed

@onready var healthComponent: HealthComponent = $HealthComponent

const THRUST_FORCE = 400
const ROTATION_SPEED = 3

var sync_position: Vector2
var sync_rotation: float

func _ready() -> void:
	healthComponent.damage_taken.connect(damage_taken_handler)
	healthComponent.health_dropped_to_zero.connect(health_dropped_to_zero_handler)
	
	sync_position = global_position
	sync_rotation = rotation



func _physics_process(delta: float) -> void:
	# only player can move its ship
	if !is_multiplayer_authority(): 
		global_position = global_position.lerp(sync_position, 0.1)
		rotation = 	lerp_angle(rotation, sync_rotation, 0.1)
		return
	
	# movement	
	angular_velocity = get_new_angular_velocity()
	apply_central_force(get_thrust_vector())
	
	
	
	rpc("sync_player_position", global_position, rotation)

func get_thrust_vector() -> Vector2:
	var thrust_vector = Vector2.ZERO
	if Input.is_action_pressed("thrust"):
		thrust_vector = -transform.y * THRUST_FORCE
	return thrust_vector

func get_new_angular_velocity() -> float:
	var local_angular_velocity = 0.0
	if Input.is_action_pressed("turn_left"):
		local_angular_velocity = -ROTATION_SPEED
	elif Input.is_action_pressed("turn_right"):
		local_angular_velocity = ROTATION_SPEED
	return local_angular_velocity


@rpc("any_peer", "call_local")
func sync_player_position(position: Vector2, rotation: float) -> void:
	sync_position = position
	sync_rotation = rotation


func damage_taken_handler() -> void:
	pass

func health_dropped_to_zero_handler() -> void:
	emit_signal("ship_destroyed")
