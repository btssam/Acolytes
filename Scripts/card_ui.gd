extends Control

var initial_position: Vector2
var up_position: Vector2 = Vector2(0, -36)

#purely for intellisense; could just do get_parent() in line
@onready var slot: Control = get_parent() as Control

func _ready() -> void:
	initial_position = position
	mouse_entered.connect(_on_mouse_entered)
	mouse_exited.connect(_on_mouse_exited)
	
func _on_mouse_entered():
	#this can be tweened to be smoother
	slot.clip_contents = false
	z_index = 1
	position = position + up_position

func _on_mouse_exited():
	slot.clip_contents = true
	z_index = 0
	position = initial_position
	
