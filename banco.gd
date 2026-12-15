extends Node2D

@export var impulso_caja: float = 240.0
@export var impulso_pendulo: float = 240.0

@onready var caja_reposo: RigidBody2D = $CajaReposo
@onready var pendulo: RigidBody2D = $Pendulo
@onready var articulacion: PinJoint2D = $Articulacion
@onready var lectura: Label = $LecturaReposo
@onready var brazo: Line2D = $Brazo

func _ready() -> void:
	caja_reposo.sleeping_state_changed.connect(_actualizar_reposo)
	_actualizar_reposo()

func _process(_delta: float) -> void:
	brazo.points = PackedVector2Array([articulacion.position, pendulo.position])

func _on_impulso_pressed() -> void:
	caja_reposo.apply_central_impulse(Vector2(impulso_caja, 0.0))

func _on_balancear_pressed() -> void:
	pendulo.apply_central_impulse(Vector2(impulso_pendulo, 0.0))

func _on_reiniciar_pressed() -> void:
	get_tree().reload_current_scene()

func _actualizar_reposo() -> void:
	lectura.text = "Caja dormida" if caja_reposo.sleeping else "Caja activa"
