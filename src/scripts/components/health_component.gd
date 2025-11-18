extends Node
class_name HealthComponent

@export var MAX_HEALTH := 1000.0

var health: float

signal health_dropped_to_zero
signal damage_taken

func _ready() -> void:
	health = MAX_HEALTH

func damage(damageTaken: float) -> void: 
	health -= damageTaken
	print("damage taken" + str(damageTaken))
	emit_signal("damage_taken")
	if health <= 0:
		print("entity is dead")
		emit_signal("health_dropped_to_zero")
