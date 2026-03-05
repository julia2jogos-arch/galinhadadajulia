extends CharacterBody2D

@export var speed: float = 220.0
@export var jump_velocity: float = -420.0
@export var gravity: float = 1200.0

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D


func _physics_process(delta: float) -> void:
	# Gravidade
	if not is_on_floor():
		velocity.y += gravity * delta

	# Movimento horizontal
	var dir := Input.get_axis("move_left", "move_right")
	velocity.x = dir * speed

	# Pulo
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity

	move_and_slide()
	update_animation(dir)


func update_animation(dir: float) -> void:
	# Se não tiver AnimatedSprite2D, não tenta animar
	if anim == null:
		return

	# Vira o sprite
	if dir != 0:
		anim.flip_h = dir < 0

	# No ar
	if not is_on_floor():
		if anim.sprite_frames.has_animation("jump"):
			anim.play("jump")
		return

	# No chão
	if dir == 0:
		if anim.sprite_frames.has_animation("idle"):
			anim.play("idle")
	else:
		if anim.sprite_frames.has_animation("run"):
			anim.play("run")
			
