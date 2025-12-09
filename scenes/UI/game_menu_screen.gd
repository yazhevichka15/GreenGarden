extends CanvasLayer

@onready var menu_container: MarginContainer = $MarginContainer


func _on_start_game_button_pressed() -> void:
	GameManager.start_game()
	menu_container.hide()


func _on_exit_game_button_pressed() -> void:
	GameManager.exit_game()
