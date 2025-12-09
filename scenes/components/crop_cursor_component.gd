class_name CropCursorComponent
extends Node

@export var tilled_ground_tilemap_layer: TileMapLayer
@onready var player: Player = get_tree().get_first_node_in_group("player")

var wheat_plant_scene = preload("res://scenes/objects/wheat_seed.tscn")
var tomato_plant_scene = preload("res://scenes/objects/tomato_seed.tscn")
var wheat_scene = preload("res://scenes/objects/wheat.tscn")
var tomato_scene = preload("res://scenes/objects/tomato.tscn")

var mouse_position: Vector2
var cell_position: Vector2i
var cell_source_id: int
var local_cell_position: Vector2
var distance: float


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("hit"):
		get_cell_under_mouse()
		
		if distance < 20.0:
			match ToolManager.selected_tool:
				DataTypes.Tools.SeedWheat:
					plant_wheat()
				DataTypes.Tools.SeedTomato:
					plant_tomato()
				DataTypes.Tools.WaterCrops:
					water_crop()


func get_cell_under_mouse() -> void:
	mouse_position = tilled_ground_tilemap_layer.get_local_mouse_position()
	cell_position = tilled_ground_tilemap_layer.local_to_map(mouse_position)
	cell_source_id = tilled_ground_tilemap_layer.get_cell_source_id(cell_position)
	local_cell_position = tilled_ground_tilemap_layer.map_to_local(cell_position)
	distance = player.global_position.distance_to(local_cell_position)


func plant_wheat():
	var wheat_instance = wheat_plant_scene.instantiate() as Node2D
	wheat_instance.global_position = local_cell_position
	get_parent().find_child("CropFields").add_child(wheat_instance)


func plant_tomato():
	var tomato_instance = tomato_plant_scene.instantiate() as Node2D
	tomato_instance.global_position = local_cell_position
	get_parent().find_child("CropFields").add_child(tomato_instance)


func water_crop():
	var crop_fields = get_parent().find_child("CropFields")
	
	for plant in crop_fields.get_children():
		if plant.global_position.distance_to(local_cell_position) < 20.0:
			if "Tomato" in plant.name:
				grow_tomato(plant)
			elif "Wheat" in plant.name:
				grow_wheat(plant)


func grow_tomato(tomato_seed: Node2D):
	if tomato_seed.has_signal("animation_finished"):
		tomato_seed.animation_finished.connect(
			_on_tomato_grown.bind(tomato_seed),
			CONNECT_ONE_SHOT
		)
		tomato_seed.play("grown")



func _on_tomato_grown(tomato_seed: Node2D):
	var tomato = tomato_scene.instantiate() as Node2D
	tomato.global_position = tomato_seed.global_position
	get_parent().find_child("CropFields").add_child(tomato)
	tomato_seed.queue_free()


func grow_wheat(wheat_seed: Node2D):
	if wheat_seed.has_signal("animation_finished"):
		wheat_seed.animation_finished.connect(
			_on_wheat_grown.bind(wheat_seed),
			CONNECT_ONE_SHOT
		)
		wheat_seed.play("grown")


func _on_wheat_grown(wheat_seed: Node2D):
	var wheat = wheat_scene.instantiate() as Node2D
	wheat.global_position = wheat_seed.global_position
	get_parent().find_child("CropFields").add_child(wheat)
	wheat_seed.queue_free()
