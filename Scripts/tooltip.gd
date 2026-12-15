extends PanelContainer


#we truly wont have more than a dozen, so this is a sufficient and effective data stucture
#just might want to store it somewhere else, so It can be seen during caard selection screens
const STATUS_TOOLTIPS: Dictionary[CardData.StatusEffects, Dictionary] = {
	CardData.StatusEffects.STUN: {
		"title": "Stun",
		"color": Color.BLUE,
		"desc": "Unit cannot act for 1 turn"
	},
	CardData.StatusEffects.POWER: {
		"title": "Power X",
		"color": Color.RED,
		"desc": "Increases or decreases outgoing damage by X",
	}
}

const KEYWORD_TOOLTIPS: Dictionary[CardData.Keywords, Dictionary] = {
	CardData.Keywords.TURN: {
		"title": "Turn",
		"color": Color.DARK_GRAY,
		"desc": "A turn is a Player Phase and an Enemy Phase"
	}
}

var active_card:CardUI

func _ready() -> void:
	Events.card_hovered.connect(_on_card_hovered)
	Events.card_unhovered.connect(_on_card_unhovered)

func _on_card_hovered(card_ui: CardUI, card_data: CardData):
	if (card_data.keywords or card_data.status_effects):
		var card_rect: Rect2 = card_ui.get_global_rect()
		
		update_tooltip_text(card_data)

		show()
		
		reset_size()
		#centered above the card with gap
		var pos := Vector2(
			card_rect.position.x + (card_rect.size.x - size.x) * 0.5,
			card_rect.position.y - size.y - 4.0
		)

		#keep inside viewport horiziontally
		pos.x = clampf(pos.x, 0.0, get_viewport_rect().size.x - size.x)
		global_position = pos
		active_card = card_ui

func update_tooltip_text(card_data):
	if card_data.status_effects:
		for status in card_data.status_effects:
			print(status)

func _on_card_unhovered(card_ui: CardUI):
	if card_ui == active_card:
		active_card = null
		hide()
