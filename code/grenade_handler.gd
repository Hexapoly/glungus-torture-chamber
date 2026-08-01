extends Node

@onready var grenade = get_parent()

@onready var explosion: AnimatedSprite2D = grenade.get_node("Explosion")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await WaitForSeconds(2)
	explod()
	
func explod():
	applyForce()
	#var explosionInst = explosion.instantiate()
	#explosionInst.global_position = grenade.global_position
	#get_tree().current_scene.add_child(explosionInst)
	#grenade.queue_free()
	grenade.freeze = true
	grenade.get_node("Sprite").visible = false
	explosion.global_rotation_degrees = 0
	explosion.trigger()
	
func applyForce():
	var bodies = grenade.get_node("BlastArea").get_overlapping_bodies()
	#print(bodies)
	for body in bodies:
		#print(body.name)
		if body is RigidBody2D:
			body.apply_central_impulse((grenade.global_position - body.global_position) * -25)
	
func WaitForSeconds(time: float):
	await get_tree().create_timer(time, false).timeout
