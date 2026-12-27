extends CanvasLayer

@onready var rejouer : Button = $Boite/Rejouer
@onready var quitter : Button = $Boite/Quitter
@onready var son : AudioStreamPlayer = $"DA SOUND"


func _ready() -> void:
	visible = false
	var player : Player = get_tree().get_first_node_in_group("player")
	player.pludepvmdr.connect( Afficher )
	rejouer.pressed.connect( Rejouer )
	quitter.pressed.connect( Quitter )


func Afficher() -> void:
	visible = true
	get_tree().paused = true
	son.play()
	rejouer.grab_focus()


func Rejouer() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()


func Quitter() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://Menu/menu.tscn")
