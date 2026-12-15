#base resource for cards; basically just a data container for now
#to make a new card, right click in the inspector -> create new resource -> CardData
class_name CardData
extends Resource

#odd; if a god, will change background color. but generic and injury will not. Will likely need another one for "current Acolyte" or something
enum CardType {GENERIC, INJURY, APOLLO, ATHENA, HERMES, ZEUS, ARES, DIONYSUS}
enum Rarity {STARTER, COMMON, UNCOMMON, RARE}
enum TargetingType {NONE, SELF, ACOLYTE, ALLY, ALL_ALLIES, ENEMY, TILE, TARGET, AOE}

enum Keywords {TURN}
enum StatusEffects{STUN, POWER}

#can use bbcode for these strings
@export var title: String = "CARD TITLE"
@export_multiline var desc: String = ""

@export var card_art: Texture2D
@export var mana_cost: int
@export var type: CardType = CardType.GENERIC
@export var rarity: Rarity = Rarity.STARTER
@export var targeting_type: TargetingType = TargetingType.TILE

#for tooltips
@export var keywords: Array[Keywords] = []
@export var status_effects: Array[StatusEffects] = []


#some other variables related to actual deck stuff, maybe like isDiscarded or isExhausted?
#maybe do some "upgraded desc" and "isUpgraded", but probably just make that another card resource
