extends CharacterBody2D

@export var speed := 200.0
@export var bullet_scene: PackedScene
@export var fire_rate := 0.15
@export var max_health := 5

var health := 0
var can_take_damage := true
var can_shoot := true

@onready var weapon := $Weapon
@onready var muzzle := $Weapon/Muzzle
@onready var sprite := $AnimatedSprite2D


func _ready():
	health = max_health


func _physics_process(delta):
	# ---- MOVEMENT ----
	var dir = Vector2.ZERO
	dir.x = Input.get_action_strength("move_right") - Input.get_action_strength("move_left")
	dir.y = Input.get_action_strength("move_down") - Input.get_action_strength("move_up")
	dir = dir.normalized()

	velocity = dir * speed
	move_and_slide()
	update_animation(dir)

	# ---- AIM ----
	weapon.look_at(get_global_mouse_position())

	# ---- SHOOT ----
	if Input.is_action_just_pressed("shoot") and can_shoot and bullet_scene:
		shoot()


func shoot():
	print("SHOOT FUNCTION CALLED")

	var bullet = bullet_scene.instantiate()
	get_tree().current_scene.add_child(bullet)

	bullet.global_position = muzzle.global_position
	bullet.direction = (get_global_mouse_position() - muzzle.global_position).normalized()



func update_animation(dir: Vector2):
	if dir == Vector2.ZERO:
		sprite.play("idle_down")
		return

	if abs(dir.x) > abs(dir.y):
		sprite.flip_h = dir.x < 0
		sprite.play("walk_right")
	else:
		sprite.flip_h = false
		if dir.y > 0:
			sprite.play("walk_down")
		else:
			sprite.play("walk_up")


func take_damage(amount: int):
	if not can_take_damage:
		return

	health -= amount
	can_take_damage = false
	print("Player HP:", health)

	if health <= 0:
		queue_free()

	await get_tree().create_timer(0.5).timeout
	can_take_damage = true
