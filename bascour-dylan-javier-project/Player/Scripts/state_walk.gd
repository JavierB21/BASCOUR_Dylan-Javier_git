class_name State_Walk extends State


@export var move_speed : float = 100.0

@onready var idle: State = $"../Idle"
@onready var attack: State = $"../Attack"

##que se passe t'il quand le joueur entre dans cet état ?
func Enter() -> void:
	player.UpdateAnimation("walk")
	pass

##que se passe t'il quand le joueur quitte cet état ?
func Exit() -> void:
	pass


func Process( _delta : float ) -> State:
	if player.direction == Vector2.ZERO: 
		return idle
	
	player.velocity = player.direction * move_speed
	
	if player.SetDirection():
		player.UpdateAnimation("walk")
	return null

##que se passe-t-il pendant la MAJ _physics_process dans cet état ?
func Physics( _delta : float ) -> State:
	return null




## Que se passe-t-il avec les événements d'entrée dans cet état ?
func HandleInput( _event: InputEvent ) -> State:
		if  _event.is_action_pressed("Attack"):
			return attack
		return null 
