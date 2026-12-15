extends CharacterBody2D
# Jugador de la pantalla jugable: se mueve, salta y empuja las cajas.

@export var speed: float = 220.0
@export var jump_force: float = 420.0
@export var push_force: float = 30.0 # lo que empuja a la caja en cada frame

var gravity: float = ProjectSettings.get_setting("physics/2d/default_gravity")


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y += gravity * delta

	if Input.is_action_just_pressed("saltar") and is_on_floor():
		velocity.y = -jump_force

	var dir := Input.get_axis("mover_izquierda", "mover_derecha")
	velocity.x = dir * speed
	move_and_slide()

	# Un CharacterBody2D no empuja solo a los RigidBody2D,
	# asi que le doy un impulso a la caja cuando choco con ella
	for i in get_slide_collision_count():
		var c := get_slide_collision(i)
		var body := c.get_collider()
		if body is RigidBody2D:
			body.apply_central_impulse(-c.get_normal() * push_force)
