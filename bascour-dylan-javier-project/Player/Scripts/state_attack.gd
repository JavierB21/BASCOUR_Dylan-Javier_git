class_name State_Attack extends State

@export_range(1,20,0.5) var decelerate_speed : float = 5.0

@export var attack_sound : AudioStream
@onready var audio : AudioStreamPlayer2D = $"../../Audio/AudioStreamPlayer2D"


@onready var walk: State = $"../Walk"
@onready var idle: State = $"../Idle"
@onready var arme: Node2D = $"../../Arme"
@onready var slash: Sprite2D = $"../../Arme/Slash"
@onready var dague: Sprite2D = $"../../Arme/Dague"
@onready var hurt_box: HurtBox = $"../../Interactions/HurtBox"



var attacking : bool = false

const POSES = {
	"down": {"dague": Vector2(-3, 10),  "slash": Vector2(0, 11),  "angle": 0},
	"up":   {"dague": Vector2(-1, -13), "slash": Vector2(0, -11), "angle": 180},
	"side": {"dague": Vector2(11, 2),   "slash": Vector2(12, 0),  "angle": -90},
}


##que se passe t'il quand le joueur entre dans cet état ?
func Enter() -> void:
	attacking = true
	hurt_box.monitoring = true
	var dir := "down"
	if player.cardinal_direction == Vector2.UP:
		dir = "up"
	elif player.cardinal_direction != Vector2.DOWN:
		dir = "side"
	var pose = POSES[dir]
	dague.position = pose["dague"]
	dague.rotation_degrees = pose["angle"]
	dague.z_index = -1 if dir == "up" else 0
	slash.position = pose["slash"]
	slash.rotation_degrees = pose["angle"]
	arme.scale.x = -1 if player.cardinal_direction == Vector2.LEFT else 1
	arme.visible = true
	slash.frame = 0
	create_tween().tween_property(slash, "frame", 5, 0.2)
	player.animation_player.play("attack_" + dir)
	player.animation_player.animation_finished.connect(EndAttack)
	
	audio.stream = attack_sound
	audio.pitch_scale = randf_range(0.9, 1.1)
	audio.play()
	await get_tree().create_timer( 0.075 ).timeout
	
func EndAttack(_anim_name : StringName) -> void:
	attacking = false
	hurt_box.monitoring = false
##que se passe t'il quand le joueur quitte cet état ?
func Exit() -> void:
	arme.visible = false
	player.animation_player.animation_finished.disconnect(EndAttack)


func Process( _delta : float ) -> State:

	player.velocity -= player.velocity * decelerate_speed * _delta
	if not attacking:
		return idle if player.direction == Vector2.ZERO else walk
	return null

##que se passe-t-il pendant la MAJ _physics_process dans cet état ?
func Physics( _delta : float ) -> State:
		return null


## Que se passe-t-il avec les événements d'entrée dans cet état ?
func HandleInput( _event: InputEvent ) -> State:
	return null 
