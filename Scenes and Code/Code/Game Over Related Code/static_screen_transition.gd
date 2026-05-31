extends AnimatedSprite2D

@onready var blip: AnimatedSprite2D = $Blip
@onready var sound: AudioStreamPlayer2D = $Sound


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func play_static():
	sound.play()
	play()
	blip.play("default")
	
	await blip.animation_finished
	
	blip.hide()
