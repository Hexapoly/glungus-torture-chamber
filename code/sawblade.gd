extends StaticBody2D

@export var rotSpeed = 5

func _process(delta: float) -> void:
	global_position = lerp(global_position, get_global_mouse_position(), 15*delta)
	global_rotation_degrees += rotSpeed
	applyForce()

func applyForce():
	var bodies = get_node("GlungArea").get_overlapping_bodies()
	#print(bodies)
	for body in bodies:
		#print(body.name)
		if body is RigidBody2D:
			body.apply_central_impulse((global_position - body.global_position) * -10)
