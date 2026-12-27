class_name Slime extends CharacterBody2D

## 
enum Comportement { PASSIF, AGRESSIF, PEUREUX }
const COULEURS = {
	Comportement.PASSIF: preload("res://Enemies/Slime/Sprite/Slime.png"),
	Comportement.AGRESSIF: preload("res://Assets/Actor/Monster/Slime2/Slime2.png"),
	Comportement.PEUREUX: preload("res://Assets/Actor/Monster/Slime3/Slime3.png"),
}
@export var comportement : Comportement = Comportement.AGRESSIF
@export var hp : int = 3
@export var vitesse : float = 30.0

@onready var sprite : Sprite2D = $Sprite2D 
@onready var hit_box : HitBox = $HitBox
@export var distance_vue : float = 70.0

var player : Player
var direction_balade : Vector2 = Vector2.ZERO
var temps_balade : float = 0.0
var anim_temps : float = 0.0
var regard : int = 0
var recul : Vector2 = Vector2.ZERO
var invincible : float = 0.0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	sprite.texture = COULEURS[ comportement ]
	player = get_tree().get_first_node_in_group("player")
	hit_box.Damaged.connect( TakeDamage )
	pass # Replace with function body.


func _physics_process(delta: float) -> void:
	# ilé ou le joueur ? a quelle distance ?!
	var vers_joueur := Vector2.ZERO
	var distance := INF
	if player:
		vers_joueur = player.global_position - global_position
		distance = vers_joueur.length()

	# Direction selon le comportement
	var dir := Vector2.ZERO
	match comportement:
		Comportement.PASSIF:
			dir = Balade(delta)
		Comportement.AGRESSIF:
			if distance < distance_vue:
				dir = vers_joueur.normalized()
			else:
				dir = Balade(delta)
		Comportement.PEUREUX:
			if distance < distance_vue:
				dir = -vers_joueur.normalized()
			else:
				dir = Balade(delta)

	# mouais ça avance (j'ai rajouté le recul ) 
	velocity = dir * vitesse + recul
	recul = recul.move_toward(Vector2.ZERO, 600 * delta)
	invincible = max(invincible - delta, 0)
	move_and_slide()
	Animer(delta, dir)
# la fonction balade 
func Balade(delta: float) -> Vector2:
	temps_balade -= delta
	if temps_balade <= 0:
		temps_balade = randf_range(1.0, 2.0)
		if randf() < 0.3:
			direction_balade = Vector2.ZERO
		else:
			direction_balade = Vector2.RIGHT.rotated(randf() * TAU)
	return direction_balade

func Animer(delta: float, dir: Vector2) -> void:
	# faut qu'ça bouge !
	if dir != Vector2.ZERO:
		anim_temps += delta
		if abs(dir.x) > abs(dir.y):
			regard = 2 if dir.x < 0 else 3
		else:
			regard = 1 if dir.y < 0 else 0
	# si il bouge pas il saute doucement sur place ?
	else:
		anim_temps += delta * 0.4

	# image  l'étape du sautillement × 4 + la direction (ou alors j
	var etape : int = int(anim_temps * 8) % 4
	sprite.frame = etape * 4 + regard



func TakeDamage( damage : int ) -> void:
	if invincible > 0:
		return
	hp -= damage
	invincible = 0.3

	# Il recule 
	if player:
		recul = (global_position - player.global_position).normalized() * 150

	# Il clignote en blanc (a voir si rouge c'est pas mieux en vrai)
	sprite.modulate = Color(10, 10, 10)
	create_tween().tween_property(sprite, "modulate", Color.WHITE, 0.15)

	# si 0 hp il DISPARAIT
	if hp <= 0:
		queue_free()
