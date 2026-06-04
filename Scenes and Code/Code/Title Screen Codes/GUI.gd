extends CanvasLayer

@onready var continuebutton: Button = $Continue
@onready var sixth_night: Button = $"6th Night"
@onready var custom_night: Button = $"Custom Night"
@onready var quit_game: Button = $"Quit Game"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	button_visibility()

func button_visibility():
	continuebutton.hide()
	sixth_night.hide()
	custom_night.hide()
	var quit_pos
	
	if Global.night <= 1:
		quit_pos = continuebutton.position
	if Global.night >= 2:
		quit_pos = sixth_night.position
		continuebutton.show()
	if Global.night_6_unlocked:
		quit_pos = custom_night.position
		sixth_night.show()
	if Global.night_7_unlocked:
		custom_night.show()
		quit_pos = quit_game.position
	
	quit_game.position = quit_pos


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
