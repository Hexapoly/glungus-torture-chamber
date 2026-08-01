extends RigidBody2D

@export var hasHitSounds = true

@export var sounds = [
	preload("res://sound/impact1.wav"),
	preload("res://sound/impact2.wav"),
	preload("res://sound/impact3.wav"),
	preload("res://sound/impact4.wav"),
	preload("res://sound/impact5.wav"),
	preload("res://sound/impact6.wav")
]
@export var breakSound = preload("res://sound/limbBreak.mp3")

var prevVelocity = 0
var velocity = 0

func _ready() -> void:
	$MouseArea.mouse_entered.connect(get_tree().current_scene.mouseEnteredProp.bind(self))
	$MouseArea.mouse_exited.connect(get_tree().current_scene.mouseExitedProp.bind(self))
	
	if hasHitSounds:
		body_entered.connect(is_body_entered.bind(self))
		
func _physics_process(_delta: float) -> void:
	velocity = linear_velocity.length() - prevVelocity
	
	if get_parent().name.contains("Glungus") and get_parent().name != "Glunguses": ## so super janky
		if velocity > 6000:
			var joints = get_parent().get_node("Joints")
			if joints:
				var joint = joints.get_node(name + "Joint")
				if joint:
					joint.queue_free()
					playAtPos(breakSound, global_position, GlobalVariables.soundEffectVolume)
					velocity = get_parent().velocity/2
					reparent(get_tree().current_scene.get_node("Glunguses"))
	
	prevVelocity = linear_velocity.length()
	#if name == "Grenade":
		#print(velocity)
	

func is_body_entered(_body: Node, _otherthingwhichidontcareabout):
	#print("noise")
	#if not name == "Glungus" and not body.get_parent() == get_parent() or name == "Glungus": ## if not part of same object
	#print("before vel")
	if velocity > 8 or velocity < -8:
		#print("playin at pos before")
		playAtPos(sounds.pick_random(), global_position, GlobalVariables.hitSoundVolume)
	
func playAtPos(stream: AudioStream, pos: Vector2, vol: float):
	#print("playing at pos")
	var sound = AudioStreamPlayer2D.new()
	sound.stream = stream
	sound.global_position = pos
	sound.volume_linear = vol
	get_tree().current_scene.add_child(sound)
	sound.play()
	sound.finished.connect(sound.queue_free)
