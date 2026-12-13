#base resource for cards; basically just a data container for now
#to make a new card, right click in the inspector -> create new resource -> CardData
class_name CardData
extends Resource

@export var title: String = "CARD TITLE"
@export_multiline var desc: String = ""
@export var card_art: Texture2D
#these should be enums probably
@export var type: String #generic, Zeus, etc.
@export var rarity: String #starter, common, rare, epic
@export var targeting_type: String #ally, Acolyte, enemy, AoE, Tile
#some other variables related to actual deck stuff, maybe like isDiscarded or isExhausted?
