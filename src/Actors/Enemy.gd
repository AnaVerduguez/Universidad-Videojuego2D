extends Actor


@onready var stomp_area: Area2D = $StompArea2D
@onready var sprite: Sprite2D = $Sprite

@export var score: = 100


func _ready() -> void:
	velocity.x = -speed.x


func _physics_process(delta: float) -> void:
	super._physics_process(delta)
	
	velocity.x *= -1 if is_on_wall() else 1
	
	# Voltear el sprite según la dirección
	if velocity.x > 0:
		sprite.flip_h = true
	elif velocity.x < 0:
		sprite.flip_h = false
	
	var snap: Vector2 = Vector2.DOWN * 60.0
	move_and_slide()
	set_floor_snap_length(snap.y)


func _on_StompArea2D_area_entered(area: Area2D) -> void:
	if area.global_position.y > stomp_area.global_position.y:
		return
	die()


func die() -> void:
	queue_free()
