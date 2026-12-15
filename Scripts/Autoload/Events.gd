#autoload, event bus - handles basically any event that needs to talk to a node that isn't part of its saved scene
extends Node

signal card_hovered(card_ui: CardUI, card_data: CardData)
signal card_unhovered(card_ui: CardUI)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
