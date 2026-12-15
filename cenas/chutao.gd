extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("chutar"):
		$Noel/AnimatedSprite2D.play("default",2,true)
		$Muse.apply_central_impulse(Vector2(1300, -1500))
		$Muse.apply_torque_impulse(135000.0) #esse eu nao conhecia
		$Muse/AnimatedSprite2D.set_frame(1)


	if Input.is_action_pressed("chutar"):
		pass
