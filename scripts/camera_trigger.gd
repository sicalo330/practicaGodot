extends Area3D

var in_trigger = false

func enter_trigger(body):
	print("Entró:", body.name)
	if body.name == "Player":
		in_trigger = true
		
func exit_trigger(body):
	print("salió:", body.name)
	if body.name == "Player":
		in_trigger = false

#_process es el update de unity
#AL parecer hay funciones como process que sí o sí requieren uno o más parámtros, si no se van a usar hay que
#Por un guion bajo como en el caso de delta que se escribiría _delta
func _process(_delta: float) -> void:
	if in_trigger && get_parent().current != true:
		get_parent().current = true
