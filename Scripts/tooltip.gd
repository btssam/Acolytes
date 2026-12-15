extends Control

var active_card:CardUI

func _ready() -> void:
	Events.card_hovered.connect(_on_card_hovered)
	Events.card_unhovered.connect(_on_card_unhovered)

func _on_card_hovered(card_ui: CardUI, card_data: CardData):
	if (card_data.keywords or card_data.status_effects) and active_card ==null:
		var card_rect: Rect2 = card_ui.get_global_rect()

		#centered above the card with gap
		var pos := Vector2(
			card_rect.position.x + (card_rect.size.x - size.x) * 0.5,
			card_rect.position.y - size.y - 4.0
		)

		#keep inside viewport horiziontally
		pos.x = clampf(pos.x, 0.0, get_viewport_rect().size.x - size.x)
		global_position = pos

		show()
		active_card = card_ui

func _on_card_unhovered(card_ui: CardUI):
	if card_ui == active_card:
		active_card = null
		hide()
