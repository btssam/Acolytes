extends Control

var active_card:CardUI

func _ready() -> void:
	Events.card_hovered.connect(_on_card_hovered)
	Events.card_unhovered.connect(_on_card_unhovered)

func _on_card_hovered(card_ui: CardUI, card_data: CardData):
	print(card_ui.get_global_rect())
	active_card = card_ui
	print('tooltip open')
	
func _on_card_unhovered(card_ui: CardUI):
	print('tooltip closed')
	#card_ui.hide()
	if card_ui == active_card:
		active_card = null
		hide()
