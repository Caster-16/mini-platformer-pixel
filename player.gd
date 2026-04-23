
extends CharacterBody2D

@onready var anim = $AnimatedSprite2D

const SPEED := 80.0
const JUMP_FORCE := -220.0
const GRAVITY := 600.0

func _physics_process(delta):
	if not is_on_floor():
		velocity.y += GRAVITY * delta

	var direction := Input.get_axis("ui_left", "ui_right")
	velocity.x = direction * SPEED

	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_FORCE

	move_and_slide()
	update_animation(direction)

func update_animation(direction):
	if not is_on_floor():
		anim.play("jum") # o "jump" si así lo nombraste
	elif direction != 0:
		anim.play("run")
		anim.flip_h = direction < 0
	else:
		anim.play("idle")
func _ready():
	print("PLAYER SCRIPT ACTIVO")
