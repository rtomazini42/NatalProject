extends Node2D
var pressionando = false
var forca = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	forca -= 12
	if forca <= 0:
		forca = 0
	$Muse/Camera2D/ProgressBar.set_value_no_signal(forca)
	
func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("forcar") and pressionando:
		forca += 300
		$Muse/Camera2D/ProgressBar.set_value_no_signal(forca)
		print(str(forca))
	if Input.is_action_just_pressed("chutar"):
		print("comecou")
		pressionando = true
		$Espera.start()





	if Input.is_action_pressed("chutar"):
		pass


func _on_espera_timeout() -> void:
	$Noel/AnimatedSprite2D.play("default",4.0,false)
	$Muse/Camera2D/ProgressBar.set_visible(false)
	$Muse.apply_central_impulse(Vector2(forca, -1500))
	$Muse.apply_torque_impulse(135000.0) #esse eu nao conhecia
	$Muse/AnimatedSprite2D.set_frame(1)
	$Espera.stop()
