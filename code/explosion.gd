extends AnimatedSprite2D

@onready var grenade = get_parent()

func _ready() -> void:
	$Audio.finished.connect(_on_audio_finished.bind())

func trigger() -> void:
	$Audio.volume_linear = GlobalVariables.soundEffectVolume
	play("default")
	$Audio.play()
	

func _on_audio_finished() -> void:
	grenade.queue_free()
	#pass
