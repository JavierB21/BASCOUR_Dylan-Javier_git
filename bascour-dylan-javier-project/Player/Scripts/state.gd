class_name State extends Node

##stocke une ref au player auquel l'état appartient
static var player: Player


func _ready() -> void:
	pass # Replace with function body.

##que se passe t'il quand le joueur entre dans cet état ?
func Enter() -> void:
	pass

##que se passe t'il quand le joueur quitte cet état ?
func Exit() -> void:
	pass


func Process( _delta : float ) -> State:
	return null

##que se passe-t-il pendant la MAJ _physics_process dans cet état ?
func Physics( _delta : float ) -> State:
	return null


## Que se passe-t-il avec les événements d'entrée dans cet état ?
func HandleInput( _event: InputEvent ) -> State:
	return null 
