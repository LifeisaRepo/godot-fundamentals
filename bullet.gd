extends RigidBody2D

@onready var trail_pivot: Node2D = $TrailPivot
@export var trail_scale_multiplier: float

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	trail_pivot.scale.x += delta * trail_scale_multiplier


func _on_timer_timeout() -> void:
	queue_free()
