extends CharacterBody2D

@export var shop: Control
@onready var sprite: Sprite2D = $Sprite2D
@export var move_speed: float = 30.0
var _time_left: float = 0.0

func _physics_process(delta: float) -> void:
	_time_left -= delta
	if _time_left <= 0.0:
		_time_left = randf_range(1.0, 3.0)
		velocity = [Vector2.UP, Vector2.DOWN, Vector2.LEFT, Vector2.RIGHT, Vector2.ZERO].pick_random() * move_speed
	move_and_slide()
	if get_slide_collision_count() > 0:
		_time_left = 0.0
	if velocity.x != 0.0:
		sprite.flip_h = velocity.x > 0.0

func _on_interaction_area_interact() -> void:
	shop.open()
