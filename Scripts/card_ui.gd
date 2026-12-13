extends Control

@export var card_data: CardData:
#	setter
	set(value):
		card_data = value
		if is_node_ready():
			apply_card_data()


var initial_position: Vector2
var up_position: Vector2 = Vector2(0, -38)

#purely for intellisense; could just do get_parent() in-line
@onready var slot: Control = get_parent() as Control

func _ready() -> void:
	apply_card_data()
	initial_position = position
	mouse_entered.connect(_on_mouse_entered)
	mouse_exited.connect(_on_mouse_exited)

func apply_card_data() -> void:
	if card_data == null:
		return
	%Title.text = card_data.title
	%Desc.text = card_data.desc
	%CardArt.texture = card_data.card_art

func _on_mouse_entered():
	#this can be tweened to be smoother
	if slot:
		slot.clip_contents = false
	else:
		print('warning: parent slot missing')
	z_index = 1
	position = initial_position + up_position

func _on_mouse_exited():
	#this can be tweened to be smoother
	if slot:
		slot.clip_contents = true
	else:
		print('warning: parent slot missing')
	z_index = 0
	position = initial_position
	
