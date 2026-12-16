extends Camera2D
@export var zoom_padrao := Vector2(1.0, 1.0) #primeira vez que uso
@export var zoom_out_alvo := Vector2(0.5, 0.5)
@export var velocidade_zoom := 6.0
var _alvo_atual := zoom_padrao
var _forca_tremor := 0.0
# Called when the node enters the scene tree for the first time.
'''func _ready() -> void:
	#position_smoothing_enabled = true
	#position_smoothing_speed = velocidade_suavizacao
	pass'''


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_pressed("ui_up"): # ou sua ação/botão
		_alvo_atual = zoom_out_alvo
	else:
		_alvo_atual = zoom_padrao
	
	zoom = zoom.lerp(_alvo_atual, delta * velocidade_zoom)


func treme(intensidade: float = 15.0) -> void:
	_forca_tremor = intensidade
