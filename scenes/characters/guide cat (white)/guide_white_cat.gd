extends Node2D

@onready var interactable_component: InteractableComponent = $InteractableComponent
@onready var interactable_label_component: Control = $InteractableLabelComponent

var quest_completed: bool = false
var required_eggs: int = 3

func _ready() -> void:
	interactable_component.interactable_activated.connect(on_interactable_activated)
	interactable_component.interactable_deactivated.connect(on_interactable_deactivated)
	interactable_label_component.hide()

func on_interactable_activated() -> void:
	if not quest_completed:
		interactable_label_component.show()

func on_interactable_deactivated() -> void:
	interactable_label_component.hide()

func _process(delta: float) -> void:
	if not quest_completed:
		if Input.is_action_just_pressed("action"):
			check_quest()

func check_quest():	
	if InventoryManager.remove_collectable("Egg", required_eggs):
		quest_completed = true
		interactable_label_component.hide()
