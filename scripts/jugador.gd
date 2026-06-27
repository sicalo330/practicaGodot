extends CharacterBody3D

var velocidad:int = 200
var direccion:Vector3

@export var gravity:float = 75.0

#mover camara
var sensibilidad:float = 0.001
@onready var camara:Camera3D = $Camera3D

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y -= gravity * delta
		
	caminar(delta)
	move_and_slide()

func _process(delta: float) -> void:
	ocultar_raton()

func _input(event):
	mover_camara(event)

func caminar(delta):
	direccion = transform.basis * Vector3(Input.get_axis("izquierda","derecha"),0,Input.get_axis("adelante","atrás")).normalized()
	
	#Al parecer el usar delta hace que el jugador se mueva a la misma velocdiad sin importar la potencia del PC
	#velocity.x = direccion.x * velocidad * delta
	velocity.z = direccion.z * velocidad * delta
	
func mover_camara(event):
	if event is InputEventMouseMotion:
		rotate_y(-event.relative.x * sensibilidad)
		camara.rotate_x(-event.relative.y * sensibilidad)
		camara.rotation.x = clamp(camara.rotation.x, deg_to_rad(-45),deg_to_rad(45))
		
func ocultar_raton():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
