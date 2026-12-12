extends Control


func _ready() -> void:
	mouse_entered.connect(_on_mouse_entered)
	
func _on_mouse_entered():
	print('hi')
