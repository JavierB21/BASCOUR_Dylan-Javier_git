extends Control

@onready var jouer : Button = $Boutons/Jouer
@onready var credits : Button = $Boutons/Credits
@onready var quitter : Button = $Boutons/Quitter
@onready var panneau : PanelContainer = $PanneauCredits
@onready var retour : Button = $PanneauCredits/VBoxContainer/Retour
@onready var boutons : VBoxContainer = $Boutons

func _ready() -> void:
	jouer.pressed.connect( Jouer )
	credits.pressed.connect( Credits )
	quitter.pressed.connect( Quitter )
	retour.pressed.connect( Retour )
	panneau.visible = false
	jouer.grab_focus()


func Jouer() -> void:
	get_tree().change_scene_to_file("res://playground.tscn")


func Credits() -> void:
	boutons.visible = false
	panneau.visible = true
	retour.grab_focus()


func Retour() -> void:
	boutons.visible = true
	panneau.visible = false
	credits.grab_focus()


func Quitter() -> void:
	get_tree().quit()
