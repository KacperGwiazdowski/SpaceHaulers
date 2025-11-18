extends Node2D

@onready var camera = $Camera2D
@onready var ship_slot = $ShipSlot
var player_ship: Ship


# TODO: this should probably be in a different place
var ship_types : Dictionary[String, PackedScene] = {
	"fighter": load("res://src/ships/fighter.tscn"),
	"frigate": load("res://src/ships/frigate.tscn")
}

func _ready() -> void:
	spawn_ship("fighter")
	
	if multiplayer.get_unique_id() == get_multiplayer_authority():
		camera.enabled = true
	else:
		camera.enabled = false

func _enter_tree() -> void:
	set_multiplayer_authority(name.to_int())

	
func spawn_ship(ship_type: String):
	
	var ship := ship_types[ship_type].instantiate()
	
	ship.set_multiplayer_authority(name.to_int())
	
	player_ship = ship
	
	ship_slot.call_deferred("add_child", ship)
	
	camera.reparent(player_ship)
	camera.global_position = player_ship.position
	
	#bind ship destruction
	player_ship.ship_destroyed.connect(on_ship_destored)
	


func on_ship_destored() -> void:
	print(name + "player is dead")
	camera.reparent(ship_slot)
	player_ship.queue_free()
	
	spawn_ship("frigate")
	
	
