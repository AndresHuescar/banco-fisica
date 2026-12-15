extends Node2D
# Pantalla jugable: hay que llevar la caja hasta la meta, arriba de la rampa,
# sin que te de el pendulo.

@export var impulso_pendulo: float = 450.0

var tiempo: float = 0.0
var jugando: bool = true
var inicio_jugador: Vector2

@onready var jugador: CharacterBody2D = $Jugador
@onready var pendulo: RigidBody2D = $Pendulo
@onready var articulacion: PinJoint2D = $Articulacion
@onready var brazo: Line2D = $Brazo


func _ready() -> void:
	inicio_jugador = jugador.position
	# Empujon al empezar para que el pendulo se ponga a balancearse
	pendulo.apply_central_impulse(Vector2(impulso_pendulo, 0.0))


func _process(delta: float) -> void:
	brazo.points = PackedVector2Array([articulacion.position, pendulo.position])

	if jugando:
		tiempo += delta
		$Tiempo.text = "Tiempo: %.1f s" % tiempo

	if Input.is_action_just_pressed("reiniciar"):
		get_tree().reload_current_scene()


# ZonaGolpe es un Area2D dentro del pendulo que solo mira la capa "jugador"
func _on_zona_golpe_body_entered(body: Node2D) -> void:
	if body == jugador and jugando:
		jugador.position = inicio_jugador
		jugador.velocity = Vector2.ZERO
		$Mensaje.text = "¡Te ha dado el péndulo!"
		get_tree().create_timer(1.5).timeout.connect(_borrar_mensaje)


# La meta solo mira la capa "cajas", asi que el jugador no cuenta
func _on_meta_body_entered(body: Node2D) -> void:
	if body.name == "Caja" and jugando:
		jugando = false
		$Mensaje.text = "¡Caja entregada en %.1f s!\nPulsa R para repetir" % tiempo


func _borrar_mensaje() -> void:
	if jugando:
		$Mensaje.text = ""
