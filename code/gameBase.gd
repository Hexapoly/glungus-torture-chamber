extends Node2D

var hoveringOver = "none"
var hoveringObject: Node2D
var holdingObject: RigidBody2D = null
var justGotThrown = false
var dragStrength = GlobalVariables.dragStrength
var dragOffset = Vector2.ZERO

var glungus = preload("res://objects/glungus.tscn")

var spawnCircle = preload("res://objects/fx/spawn_circle.tscn")

var items = {
	"Grenade" = preload("res://objects/grenade.tscn"),
	"Sawblade" = preload("res://objects/sawblade.tscn")
}

var sounds = {
	"pop" = preload("res://sound/pop.ogg")
}
@onready var sfx = $SoundEffects

var selectedItem = items["Grenade"]

#var isSawblade = false

@onready var glungusesFolder = get_node("Glunguses")
@onready var propsFolder = get_node("Props")

@onready var UI = $UI
@onready var ItemsControl: Control = UI.get_node("Items")
@onready var SelectCircle: TextureRect = ItemsControl.get_node("SelectCircle")

var selectCircleOffset = Vector2(-4,-4)

@onready var Music = $Music

func _ready() -> void:
	for buttons in ItemsControl.get_children():
		if buttons is TextureButton:
			buttons.pressed.connect(buttonPress.bind(buttons))
			
func buttonPress(button: TextureButton):
	selectedItem = items[button.name]
	playSound(sounds["pop"])
	moveCircleToButton(button)

func spawnProp(spawnPosition: Vector2):
	var prop = selectedItem.instantiate()
	prop.global_position = spawnPosition
	propsFolder.add_child(prop)
	doSpawnCircles(spawnPosition)
	playSound(sounds["pop"])

func grabObject():
		holdingObject = hoveringObject
		print("Grab the prop")
		#dragOffset = holdingObject.global_position - get_global_mouse_position()
		print(dragOffset)
		
func releaseObject():
	print("Release the prop at a velocity.x of " + str(holdingObject.linear_velocity.x))
	holdingObject = null
	
func mouseEnteredProp(prop):
	hoveringOver = "prop"
	hoveringObject = prop
	#print(prop)
	#print("hovering over " + str(prop))
	
func mouseExitedProp(prop):
	hoveringOver = "none"
	if hoveringObject == prop:
		hoveringObject = null
		#print("no longer hovering over " + str(prop))
		
func glungingit(spawnPosition: Vector2):
	var glungusInst = glungus.instantiate()
	glungusInst.name = "Glungus" + str(glungusesFolder.get_child_count() + 1) ## iterate name
	glungusInst.global_position = spawnPosition
	glungusesFolder.add_child(glungusInst)
	doSpawnCircles(spawnPosition)
	
func _unhandled_input(event: InputEvent) -> void: ## move here so ui cliocks dont trigger spawn
	if event is InputEventMouseButton or event is InputEventScreenTouch:
		if event.pressed:
			#grabObject()
			if hoveringObject:
				grabObject()
			else:
				#if selectedItem == items["Sawblade"]:
					#isSawblade = true
					
				spawnProp(get_global_mouse_position())
				#pass
		elif !event.pressed:
			if holdingObject:
				releaseObject()
			elif selectedItem == items["Sawblade"]:
				deleteSawblade()

	if event.is_action_pressed("G"):
		glungingit(get_global_mouse_position())

func _physics_process(_delta: float) -> void:
	Music.volume_db = GlobalVariables.musicVolume
		
	#if Input.is_action_just_pressed("F"):
	#	spawnProp(get_global_mouse_position())

	if holdingObject:
		var a = get_global_mouse_position() + dragOffset
		var b = holdingObject.global_position
		
		holdingObject.set_linear_velocity((a-b) * dragStrength)
		
		if Input.is_action_pressed("E") or Input.is_action_pressed("Q"):
			holdingObject.set_angular_velocity(Input.get_axis("Q", "E") * GlobalVariables.rotSpeed)
			
	if Input.is_action_just_pressed("Esc"):
		get_tree().paused = !get_tree().paused


func glungSpawnButton() -> void:
	playSound(sounds["pop"])
	glungingit(get_viewport_rect().size/2)


func glungDeleteButton() -> void:
	playSound(sounds["pop"])
	for glunguses in glungusesFolder.get_children():
		doSpawnCircles(glunguses.global_position)
		glunguses.queue_free()
		
func propDeleteButton() -> void:
	playSound(sounds["pop"])
	for props in propsFolder.get_children():
		doSpawnCircles(props.global_position)
		props.queue_free()
	
func playSound(stream: AudioStream):
	sfx.stream = stream
	sfx.play()
	
func moveCircleToButton(button: TextureButton):
	SelectCircle.position = button.position + selectCircleOffset
	
func doSpawnCircles(spawnPosition: Vector2):
	var circleInst = spawnCircle.instantiate()
	circleInst.global_position = spawnPosition
	add_child(circleInst)
	
func deleteSawblade():
	#isSawblade = false
	var blade = propsFolder.get_node("Sawblade")
	blade.queue_free()
	doSpawnCircles(get_global_mouse_position())
