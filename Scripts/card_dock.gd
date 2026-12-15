extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	adjust_card_overlap()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	#technically should be done when card is drawn/discarded, but it is so simple, efficiency DOES NOT matter here. can easily move it once draw/discard functions are made
	adjust_card_overlap()

func adjust_card_overlap():
#	you could make this more dynamic, do some ratio math, but works well as is. we also probably want max hand size anyway, for design reasons
	if %HBoxContainer.get_child_count() > 12:
		print('error: more than 12 cards, does not fit in ui')
		%HBoxContainer.add_theme_constant_override("separation", -16)
	elif %HBoxContainer.get_child_count() > 9:
		%HBoxContainer.add_theme_constant_override("separation", -16)
	else:
		%HBoxContainer.add_theme_constant_override("separation", 2)
