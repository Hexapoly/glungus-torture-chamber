extends CanvasLayer

@onready var PausePanel = $PausePanel
@onready var MusicVolumeSlider = $PausePanel/Options/MusicVolumeSlider
@onready var HitVolumeSlider = $PausePanel/Options/HitVolumeSlider
@onready var FXVolumeSlider = $PausePanel/Options/FXVolumeSlider

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	MusicVolumeSlider.value = GlobalVariables.musicVolume
	HitVolumeSlider.value = GlobalVariables.hitSoundVolume
	FXVolumeSlider.value = GlobalVariables.soundEffectVolume


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	PausePanel.visible = get_tree().paused
		
	GlobalVariables.musicVolume = MusicVolumeSlider.value
	GlobalVariables.hitSoundVolume = HitVolumeSlider.value
	GlobalVariables.soundEffectVolume = FXVolumeSlider.value
