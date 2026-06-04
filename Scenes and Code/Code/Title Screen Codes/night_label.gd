extends Label


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Global.night <= 5:
		text = "Night " + str(Global.night)
	else:
		text = "Night 5"


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
