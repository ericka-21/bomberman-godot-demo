extends CharacterBody2D


const SPEED = 300.0
var est:Vector2 =Vector2.DOWN

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var player: CharacterBody2D = $"."
var BOMBA=load("res://scenes/bomb.tscn")

func _physics_process(_delta: float) -> void:
	
	mover()
	proceso_animacion(est)
	bomba()
	move_and_slide()
	
func mover()->void:
	var direction := Input.get_vector("ui_left", "ui_right","ui_up","ui_down")
	if direction!=Vector2.ZERO:
		velocity = direction * (SPEED+SPEED*0.2)
		est=direction
	else:
		velocity=Vector2.ZERO
		
	
	
#SPEED*0.2 remplazar con calculo de multiplicador de veolocidad
func proceso_animacion(direction)->void:
	if velocity!=Vector2.ZERO:
		rep_animacion("walk",direction)	
	else:
		rep_animacion("idle",direction)	
		
func rep_animacion(accion:String, dir:Vector2)->void:
	if dir.y<0:
		animated_sprite_2d.play(accion+"U")
	elif dir.y>0:
		animated_sprite_2d.play(accion+"D")
	elif dir.x!=0:
		animated_sprite_2d.play(accion+"F")
		animated_sprite_2d.flip_h=dir.x<0
		

	pass
func bomba()->void:
	if Input.is_action_just_pressed("ui_accept"):
		var bomb = BOMBA.instantiate()
		bomb.position=player.position
		add_sibling(bomb)
