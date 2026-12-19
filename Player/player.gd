extends CharacterBody2D

@export var tilemaplayer : TileMapLayer

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D

var has_key : bool = false
var has_double_jump : bool = false
var can_double_jump : bool = false
const SPEED = 250.0
const JUMP_VELOCITY = -350.0


func _ready() -> void:
	anim.play("Idle")
#	var r = tilemaplayer.get_used_rect()
#	var vp = tilemaplayer.get_viewport_rect()
#	var qs = tilemaplayer.rendering_quadrant_size

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
 
	if Input.is_action_just_pressed("прыжок"):
		if is_on_floor():
			can_double_jump = true
			velocity.y = JUMP_VELOCITY
		elif has_double_jump and can_double_jump:
			can_double_jump = false
			velocity.y = JUMP_VELOCITY * 0.85

	var direction := Input.get_axis("влево", "вправо")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	update_anim()
	move_and_slide()
	if position.y > 480:
		on_death()

func update_anim():
	if velocity.x < 0:
		anim.flip_h = true
	elif velocity.x > 0:
		anim.flip_h = false

	if velocity.x:
		anim.play("Run")
	else:
		anim.play("Idle")

	if velocity.y < 0:
		anim.play("Jump")
	elif velocity.y > 0:
		anim.play("Fall")

func on_death():
	get_tree().call_deferred("change_scene_to_file", "res://Menu/game_over.tscn")
	self.queue_free()


func _on_pickup_area_entered(area: Area2D) -> void:
	if area.has_method("on_pickup"):
		area.on_pickup(self)
