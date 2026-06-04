extends Container

@onready var ani_name: Label = $Name
@onready var image: TextureRect = $Image
@onready var ai_level: Label = $"AI Level"
@onready var level_setting: HBoxContainer = $"Level Setting"
@onready var number: Label = $"Level Setting/Number"
@onready var ready_button: Button = $"../../Ready Button"

@export var level = 0

#image path
var animatronics = {
	"BONNIE" : preload("uid://c63rgrja5tu6p"),
	"CHICA" : preload("uid://cvm2igipq38rd"),
	"FOXY" : preload("uid://dgavoq4c3mq2o"),
	"FREDDY" : preload("uid://vtejgpurbglb")
}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	match self.name:
		"Freddy Level":
			animatronic_UI_handler("Freddy")
		"Bonnie Level":
			animatronic_UI_handler("Bonnie")
		"Chica Level":
			animatronic_UI_handler("Chica")
		"Foxy Level":
			animatronic_UI_handler("Foxy")

func animatronic_UI_handler(who):
	ani_name.text = who
	image.texture = animatronics[who.to_upper()]

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	number.text = str(level)


func _on_left_button_pressed() -> void:
	if level > 0:
		level -= 1
		seperation_setter()


func _on_right_button_pressed() -> void:
	if level < 20:
		level += 1
		seperation_setter()

func seperation_setter():
	if level >= 10:
#		level_setting.separation = 64
		level_setting.add_theme_constant_override("separation", 64)
	else:
#		level_setting.separation = 76
				level_setting.add_theme_constant_override("separation", 76)
