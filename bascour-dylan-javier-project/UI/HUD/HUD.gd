extends CanvasLayer

const COEUR = preload("res://Assets/Ui/Receptacle/Heart.png")

@onready var boite : HBoxContainer = $HBoxContainer
var player : Player


func _ready() -> void:
	player = get_tree().get_first_node_in_group("player")
	player.HpChanged.connect( MettreAJour )
	MettreAJour( player.hp, player.max_hp )


func MettreAJour( hp : int, max_hp : int ) -> void:
	for c in boite.get_children():
		c.queue_free()

	for i in range( max_hp / 4 ):
		var quarts : int = clamp( hp - i * 4, 0, 4 )
		var image := AtlasTexture.new()
		image.atlas = COEUR
		image.region = Rect2( quarts * 16, 0, 16, 16 )
		var coeur := TextureRect.new()
		coeur.texture = image
		boite.add_child( coeur )
