extends Node2D

@onready var freddy_level: VBoxContainer = $"Animatronic Setting/Freddy Level"
@onready var bonnie_level: VBoxContainer = $"Animatronic Setting/Bonnie Level"
@onready var chica_level: VBoxContainer = $"Animatronic Setting/Chica Level"
@onready var foxy_level: VBoxContainer = $"Animatronic Setting/Foxy Level"
@onready var ready_button: Button = $"Ready Button"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_ready_button_pressed() -> void:
	Global.freddy_level = freddy_level.level
	Global.bonnie_level = bonnie_level.level
	Global.chica_level = chica_level.level
	Global.foxy_level = foxy_level.level
	
	print(
		"Freddy Level is: " + str(Global.freddy_level) + "\n",
		"Bonnie Level is: " + str(Global.bonnie_level) + "\n",
		"Chica Level is: " + str(Global.chica_level) + "\n",
		"Foxy Level is: " +str(Global.foxy_level) + "\n"
	)
	
	get_tree().change_scene_to_file("res://Scenes and Code/Scenes/night_start_screen.tscn")
