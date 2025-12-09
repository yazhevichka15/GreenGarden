extends Node2D

@onready var background: Node2D = $Background

func _ready() -> void:
	background.process_mode = Node.PROCESS_MODE_DISABLED
