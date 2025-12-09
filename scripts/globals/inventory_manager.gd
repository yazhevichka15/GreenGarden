extends Node

var inventory: Dictionary = Dictionary()

signal inventory_changed

func add_collectable(collectable_name: String) -> void:
	inventory.get_or_add(collectable_name)
	
	if inventory[collectable_name] == null:
		inventory[collectable_name] = 1
	else: 
		inventory[collectable_name] += 1 
		
	inventory_changed.emit()


func remove_collectable(collectable_name: String, count: int) -> bool:
	inventory.get(collectable_name)
	
	if inventory[collectable_name] != null and inventory[collectable_name] >= count:
		inventory[collectable_name] -= count
		inventory_changed.emit()
		return true
	else:
		return false
