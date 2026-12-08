extends Area2D

@onready var polygon_2d: Polygon2D = $Polygon2D
@onready var pop_audio: AudioStreamPlayer2D = $AudioStreamPlayer2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	rotation_degrees = randf_range(0.0, 360.0)
	polygon_2d.color.s = 0.5
	polygon_2d.color.h = randf()
	var tween = create_tween()
	tween.tween_property(polygon_2d, "scale", Vector2.ONE, 0.2).from(Vector2(1.5, 1.5))

func _on_body_entered(body: Node2D) -> void:
	if body is RigidBody2D:
		body.queue_free()
		# flasht he enemies white
		polygon_2d.color = Color.WHITE
		scale = scale * 1.5
		# Disable collision masks of this enemy
		collision_mask = 0
		pop_audio.play()
		# wait for 0.05s
		await get_tree().create_timer(0.05).timeout
		# destroy enemy
		queue_free()
