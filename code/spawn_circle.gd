extends Node2D


func _ready() -> void:
	$Animator.play("Expand")
	#pass

func _on_animator_animation_finished(anim_name: StringName) -> void:
	if anim_name == "Expand":
		queue_free()
		#pass
