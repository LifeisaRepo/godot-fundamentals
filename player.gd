extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("Hello World!")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	look_at(get_global_mouse_position())

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.pressed:
			print("Shoot!")
