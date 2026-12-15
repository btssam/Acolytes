class_name CardUI
extends Control

@export var card_data: CardData:
#	setter
	set(value):
		card_data = value
		if is_node_ready():
			apply_card_data()

const MANA_ICONS: Dictionary[int, Texture2D] = {
	0: preload("res://Assets/UI/Icons/Sprites/Boardgames_Chip_Token_Circle_0_Zero.png"),
	1: preload("res://Assets/UI/Icons/Sprites/Boardgames_Chip_Token_Circle_1_One.png"),
	2: preload("res://Assets/UI/Icons/Sprites/Boardgames_Chip_Token_Circle_2_Two.png"),
	3: preload("res://Assets/UI/Icons/Sprites/Boardgames_Chip_Token_Circle_3_Three.png"),
	4: preload("res://Assets/UI/Icons/Sprites/Boardgames_Chip_Token_Circle_4_Four.png"),
	5: preload("res://Assets/UI/Icons/Sprites/Boardgames_Chip_Token_Circle_5_Five.png"),
	6: preload("res://Assets/UI/Icons/Sprites/Boardgames_Chip_Token_Circle_6_Six.png"),
}

const TARGETING_ICONS: Dictionary[CardData.TargetingType, Texture2D] = {
	CardData.TargetingType.TILE: preload("res://Assets/UI/Icons/Sprites/Boardgames_Tetris_Piece_Block.png"),
	CardData.TargetingType.ENEMY: preload("res://Assets/UI/Icons/Sprites/Boardgames_Meeple_Big_Red.png"),
	CardData.TargetingType.ALLY: preload("res://Assets/UI/Icons/Sprites/Boardgames_Meeple_Big_Green.png"),
	CardData.TargetingType.ALL_ALLIES: preload("res://Assets/UI/Icons/Sprites/Boardgames_Meeple_Big_3D_Green.png"),
	CardData.TargetingType.NONE: null,
	# add the rest of CardData.TargetingType here
}

const BACKGROUND_COLORS: Dictionary[CardData.CardType, Color] = {
	CardData.CardType.APOLLO: Color(0.676, 0.269, 0.186, 1.0),
	CardData.CardType.ZEUS: Color(0.65, 0.532, 0.208, 1.0),
	CardData.CardType.ATHENA: Color(0.302, 0.433, 0.63, 1.0),
}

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
	%Title.text = card_data.title.to_upper()
	%Desc.text = card_data.desc
	%CardArt.texture = card_data.card_art
	
	var mana_icon: Texture2D = MANA_ICONS.get(card_data.mana_cost, null)
	%ManaIcon.texture = mana_icon
	if mana_icon:
		%ManaIcon.visible =  true
	else:
		%ManaIcon.visible =  false
		print('warning: no mana icon found')
	
	if card_data.targeting_type == CardData.TargetingType.NONE:
		%TargetIcon.texture = null
		%TargetIcon.visible = false
	else:
		var target_icon: Texture2D = TARGETING_ICONS.get(card_data.targeting_type, null)
		%TargetIcon.texture = target_icon
		if target_icon:
			%TargetIcon.visible =  true
		else:
			%TargetIcon.visible =  false
			print('warning: no target icon found')
	
	var card_color: Color = BACKGROUND_COLORS.get(card_data.type, Color.WHITE)
	if card_color:
		%Border.modulate = card_color



func _on_mouse_entered():
	#this can be tweened to be smoother
	if slot:
		slot.clip_contents = false
	else:
		print('warning: parent slot missing')
	z_index = 1
	position = initial_position + up_position
	
	Events.card_hovered.emit(self, card_data)

func _on_mouse_exited():
	#this can be tweened to be smoother
	if slot:
		slot.clip_contents = true
	else:
		print('warning: parent slot missing')
	z_index = 0
	position = initial_position
	
	Events.card_unhovered.emit(self)
	
