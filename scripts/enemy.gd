extends CharacterBody2D

const  speed = 100
const distance = 300

var start_position: Vector2
var direction: int = 1

func _ready():
	start_position = position

func _physics_process(delta):
	# Move the character
	velocity.x = speed * direction
	move_and_slide()
	
	# Check distance and flip direction
	if abs(position.x - start_position.x) > distance:
		direction *= -1


func _on_area_2d_area_shape_entered(area_rid: RID, area: Area2D, area_shape_index: int, local_shape_index: int) -> void:
	queue_free() # Replace with function body.
