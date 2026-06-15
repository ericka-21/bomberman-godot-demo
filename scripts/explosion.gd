extends StaticBody2D
@onready var bombap: StaticBody2D = $"."
@onready var bomba: Area2D = $BOMBA



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	await get_tree().create_timer(0.2).timeout
	queue_free()


func _on_explosion_v_body_entered(body: Node2D) -> void:
	print("body: ",body)
	
	 # Replace with function body.


func _on_explosion_h_body_entered(body: Node2D) -> void:
	print("body: ",body)
	


func _on_explosion_v_area_shape_entered(area_rid: RID, area: Area2D, area_shape_index: int, local_shape_index: int) -> void:
	if (area.name!="ExplosionV") and(area.name!="ExplosionH"):
		print("area: ",area)
	else:
		pass
	 # Replace with function body.


func _on_explosion_h_area_shape_entered(area_rid: RID, area: Area2D, area_shape_index: int, local_shape_index: int) -> void:
	if (area.name!="ExplosionV") and(area.name!="ExplosionH"):
		pass
		
	else:
		pass

	
