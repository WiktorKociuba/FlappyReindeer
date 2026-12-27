extends CharacterBody2D

signal died

const SPEED = 300.0
const JUMP_VELOCITY = -400.0
var started = false
var alive = true

func _physics_process(delta: float) -> void:
	if not alive:
		return
	if Input.is_action_just_pressed("ui_accept"):
		velocity.y = JUMP_VELOCITY
		started = true
	if not started: 
		return
	if not is_on_floor():
		velocity += get_gravity() * delta
	velocity.x = SPEED
	$Sprite2D.rotation = clampf(velocity.y/1000.0,-0.5,0.8)
	if get_slide_collision_count() > 0:
		die()

	move_and_slide()

func die() -> void:
	alive = false
	died.emit()
