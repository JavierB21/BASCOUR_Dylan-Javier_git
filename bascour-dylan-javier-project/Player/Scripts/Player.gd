class_name Player extends CharacterBody2D

var cardinal_direction : Vector2 = Vector2.DOWN
var direction : Vector2 = Vector2.ZERO
var move_speed : float = 100.0

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var sprite_2d: Sprite2D = $Sprite2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	
	
	direction.x = Input.get_action_strength("right") - Input.get_action_strength("left")
	direction.y = Input.get_action_strength("down") - Input.get_action_strength("up")
	
	velocity = direction * move_speed
	SetDirection()
	UpdateAnimation()
	
	pass
	## a chaque tic physique 
func _physics_process(delta: float) -> void:
	move_and_slide()



func SetDirection() -> bool: 
	if direction == Vector2.ZERO:
		return false  # not moving: keep facing the last direction

	var new_dir : Vector2 = cardinal_direction

	if direction.y == 0:
		new_dir = Vector2.LEFT if direction.x < 0 else Vector2.RIGHT
	elif direction.x == 0:
		new_dir = Vector2.UP if direction.y < 0 else Vector2.DOWN
	# diagonal: keep the current facing so the animation doesn't flicker

	if new_dir == cardinal_direction:
		return false
	cardinal_direction = new_dir
	sprite_2d.flip_h = cardinal_direction == Vector2.LEFT
	return true


func SetState() -> bool:
	
	return true 


func UpdateAnimation() -> void:
	
	var animation = "RESET"
	if cardinal_direction == Vector2.DOWN:
		animation = "walk_down"
	elif cardinal_direction == Vector2.UP:
		animation = "walk_up"
	elif cardinal_direction == Vector2.LEFT:
		animation = "walk_side"
		sprite_2d.flip_h = true
	elif cardinal_direction == Vector2.RIGHT:
		animation = "walk_side"
		sprite_2d.flip_h = false

	if direction == Vector2.ZERO:
		animation_player.play(animation)
		animation_player.seek(0.0, true)
		animation_player.pause()
	elif animation_player.current_animation != animation or not animation_player.is_playing():
		animation_player.play(animation)
