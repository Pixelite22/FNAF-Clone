extends Node2D

@onready var game_over_screen: Sprite2D = $"Game Over Screen"
@onready var static_screen_transition: AnimatedSprite2D = $"Static Screen Transition"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func screen_tween():
	var tween = create_tween()
	
	tween.tween_property(static_screen_transition, "modulate:a", 0.0, 5.0)
