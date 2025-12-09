extends PanelContainer

@onready var egg_label: Label = $MarginContainer/VBoxContainer/Egg/EggLabel
@onready var milk_label: Label = $MarginContainer/VBoxContainer/Milk/MilkLabel
@onready var wheat_label: Label = $MarginContainer/VBoxContainer/Wheat/WheatLabel
@onready var tomato_label: Label = $MarginContainer/VBoxContainer/Tomato/TomatoLabel


func _ready() -> void:
	InventoryManager.inventory_changed.connect(on_inventory_changed)


func on_inventory_changed() -> void:
	var inventory: Dictionary = InventoryManager.inventory
	print(inventory)
	if inventory.has("Egg"):
		egg_label.text = str(inventory["Egg"])
		
	if inventory.has("Milk"):
		milk_label.text = str(inventory["Milk"])
		
	if inventory.has("Wheat"):
		wheat_label.text = str(inventory["Wheat"])
	
	if inventory.has("Tomato"):
		tomato_label.text = str(inventory["Tomato"])
