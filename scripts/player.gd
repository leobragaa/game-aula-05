extends CharacterBody2D

@export var velocidade: float = 90.0
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D

func _physics_process(delta: float) -> void:
	
	var direction := Input.get_vector("left", "right", "up", "down")
	var running = Input.is_action_pressed("shift")
	
	if running:
		velocity = (direction * velocidade) * 1.80
	else:
		velocity = direction * velocidade
	
	move_and_slide()
	
	if direction == Vector2.ZERO:
		anim.stop()
		return
		
	if abs(direction.x) > abs(direction.y):
		if direction.x > 0:
			anim.play("run")
			anim.flip_h = true
		else:
			anim.play("run")
			anim.flip_h = false
	else:
		if direction.y > 0:
			anim.play("move_down")
		else:
			anim.play("move_up")
	
	
