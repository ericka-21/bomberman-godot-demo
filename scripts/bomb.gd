extends StaticBody2D


@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var bombhitbox: CollisionShape2D = $bombhitbox
@onready var bomba: StaticBody2D = $"."


var EXPLOSION=load("res://scenes/explosion.tscn")



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	 # Replace with function body.
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	
	await get_tree().create_timer(1.0).timeout
	
	var fuego = EXPLOSION.instantiate()
	fuego.position=bomba.position
	borrar(fuego)
	
func borrar(fuego)->void:
		queue_free()
		add_sibling(fuego)

func _on_bomba_area_entered(area: Area2D) -> void:
	var fuego = EXPLOSION.instantiate()
	fuego.position=bomba.position
	queue_free()
	add_sibling(fuego)
	pass # Replace with function body.
