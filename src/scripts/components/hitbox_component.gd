extends Area2D
class_name HitboxComponent

@export var health_component : HealthComponent

func damage(damageTaken: float) -> void:
	if health_component:
		health_component.damage(damageTaken)


func _on_area_entered(area: Area2D) -> void:
	if area.get_parent() is RigidBody2D:
		var damage_to_apply = calculate_damage(area)
		damage(damage_to_apply)
	
	

func calculate_damage(area: Area2D) -> float:
	var foregin_rigid_body = area.get_parent() as RigidBody2D
	var foregin_linear_velocity = foregin_rigid_body.linear_velocity
	var my_rigid_body = get_parent() as RigidBody2D
	var my_linear_velocity = my_rigid_body.linear_velocity
	
	var relative_velocity = foregin_linear_velocity - my_linear_velocity
	
	return relative_velocity.length()
	
