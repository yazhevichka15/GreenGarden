extends PanelContainer

@onready var tool_water: Button = $MarginContainer/HBoxContainer/ToolWater
@onready var tool_tul: Button = $MarginContainer/HBoxContainer/ToolTul
@onready var tool_axe: Button = $MarginContainer/HBoxContainer/ToolAxe
@onready var tool_seed_wheat: Button = $MarginContainer/HBoxContainer/ToolSeedWheat
@onready var tool_seed_tomato: Button = $MarginContainer/HBoxContainer/ToolSeedTomato


func _on_tool_water_pressed() -> void:
	ToolManager.select_tool(DataTypes.Tools.WaterCrops)


func _on_tool_tul_pressed() -> void:
	ToolManager.select_tool(DataTypes.Tools.TillGround)


func _on_tool_axe_pressed() -> void:
	ToolManager.select_tool(DataTypes.Tools.AxeWood)


func _on_tool_seed_wheat_pressed() -> void:
	ToolManager.select_tool(DataTypes.Tools.SeedWheat)


func _on_tool_seed_tomato_pressed() -> void:
	ToolManager.select_tool(DataTypes.Tools.SeedTomato)


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_RIGHT:
			ToolManager.select_tool(DataTypes.Tools.None)
			tool_water.release_focus()
			tool_tul.release_focus()
			tool_axe.release_focus()
			tool_seed_wheat.release_focus()
			tool_seed_tomato.release_focus()
