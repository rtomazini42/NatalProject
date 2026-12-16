extends Node2D
var pressionando = false
var forca = 0
const FORCA_MAXIMA := 12400.0 
var pos_inicial_x := 0.0
#var pos_inicial_y := 0.0
var ingles = false
var eh_mobile := false

#enum Estado { MIRANDO, CARREGANDO, LANCADO } #godot Notes, obrigado
enum Estado { MIRANDO, CARREGANDO, LANCADO, PARADO }
var estado_atual := Estado.MIRANDO

#godot notes, vou botar angulo aqui:
var angulo_graus := 0.0
var direcao_angulo := 1.0 # aqui vai de 1 a 90
const VELOCIDADE_ANGULO := 120.0 #ver se acompanha
const COMPRIMENTO_LINHA := 150.0 #
var ja_caiu_uma_vez = false
var tocou_no_chao := false
func _ready() -> void:
	print("Tocando áudio? ", $AudioStreamPlayer.playing, " | Stream: ", $AudioStreamPlayer.stream)

	#$AudioStreamPlayer2D.play()
	if OS.get_name() == "Android":
		OS.request_permissions()

	eh_mobile = OS.has_feature("mobile") or OS.has_feature("web_android") or OS.has_feature("web_ios")
	$ui/ButtonMirar.set_visible(eh_mobile)
	$ui/ButtonChutar.set_visible(false)

	pos_inicial_x = $Muse.global_position.x
	#pos_inicial_y = $Muse.global_position.y
	$Muse.gravity_scale = 3.0 
	$Muse.linear_damp = 0.2
	$Muse.angular_damp = 2.0 #sofrimento tem limite
	
	$Line2D.global_position = $Muse.global_position
	if $Line2D.get_point_count() < 2:
		$Line2D.add_point(Vector2.ZERO)
		$Line2D.add_point(Vector2(COMPRIMENTO_LINHA, 0))

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	'''forca -= 150
	if forca <= 0:
		forca = 0
	$Muse/Camera2D/ProgressBar.set_value_no_signal(forca)'''
	
	#if pressionando:
	#	forca = max(forca - 900.0 * delta, 0.0)
	#	$Muse/Camera2D/ProgressBar.set_value_no_signal(forca)
	match estado_atual:
		Estado.MIRANDO:
			angulo_graus += direcao_angulo * VELOCIDADE_ANGULO * delta
			if angulo_graus >= 90.0:
				angulo_graus = 90.0
				direcao_angulo = -1.0
			elif angulo_graus <= 0.0:
				angulo_graus = 0.0
				direcao_angulo = 1.0
			var radianos := deg_to_rad(-angulo_graus) #nem entendi
			var ponto_final := Vector2.from_angle(radianos) * COMPRIMENTO_LINHA
			$Line2D.set_point_position(1, ponto_final)
			
		Estado.CARREGANDO:
			forca = max(forca - 900.0 * delta, 0.0)
			$Muse/Camera2D/ProgressBar.set_value_no_signal(forca)
	
func _physics_process(delta: float) -> void:
	'''if Input.is_action_just_pressed("forcar") and pressionando:
		#forca += 41300 #teste
		forca = clamp(forca + 800.0, 0.0, FORCA_MAXIMA)
		$Muse/Camera2D/ProgressBar.set_value_no_signal(forca)
		#print(str(forca))
	if Input.is_action_just_pressed("chutar"):
		#print("comecou")
		pressionando = true
		$Espera.start()'''
	'''if Input.is_action_just_pressed("chutar") and estado_atual == Estado.MIRANDO:
		estado_atual = Estado.CARREGANDO
		$Muse/Camera2D/ProgressBar.visible = true
		$Espera.start()
	if Input.is_action_just_pressed("forcar") and estado_atual == Estado.CARREGANDO:
		forca = clamp(forca + 800.0, 0.0, FORCA_MAXIMA)
		$Muse/Camera2D/ProgressBar.set_value_no_signal(forca)'''
	'''match estado_atual:
		Estado.MIRANDO:
			angulo_graus += direcao_angulo * VELOCIDADE_ANGULO * delta
			if angulo_graus >= 90.0:
				angulo_graus = 90.0
				direcao_angulo = -1.0
			elif angulo_graus <= 0.0:
				angulo_graus = 0.0
				direcao_angulo = 1.0
			var radianos := deg_to_rad(-angulo_graus) #nem entendi
			var ponto_final := Vector2.from_angle(radianos) * COMPRIMENTO_LINHA
			$Line2D.set_point_position(1, ponto_final)
			
		Estado.CARREGANDO:
			forca = max(forca - 900.0 * delta, 0.0)
			$Muse/Camera2D/ProgressBar.set_value_no_signal(forca)''' # meu deus
			
	if Input.is_action_just_pressed("chutar"):
		iniciar_carregamento()
	if Input.is_action_just_pressed("forcar"):
		aumentar_forca()

	if estado_atual == Estado.LANCADO and tocou_no_chao:
		if $Muse.linear_velocity.length() < 10.0 and abs($Muse.angular_velocity) < 0.2:
			estado_atual = Estado.PARADO

			$Muse.linear_velocity = Vector2.ZERO
			$Muse.angular_velocity = 0.0
			var pixels_percorridos: float = $Muse.global_position.x - pos_inicial_x #olha, tem que delcarar variavel
			#var pixels_percorridos := $Muse.global_position.x - pos_inicial_x 
			var metros := roundi(pixels_percorridos / 600.0)
			#print("Distância: ", metros, "m")


			$ui/cartao/Placa/PlacaLetra.text = str(metros) + "metros" 
			$ui/cartao.visible = true




	if Input.is_action_pressed("chutar"):
		pass


func _on_espera_timeout() -> void:
	'''pressionando = false
	$Noel/AnimatedSprite2D.play("default",4.0,false)
	$Muse/Camera2D/ProgressBar.set_visible(false)
	#$Muse.apply_central_impulse(Vector2(forca, -1500))
	$Muse.apply_central_impulse(Vector2(forca, -forca * 1.6))
	#$Muse.apply_torque_impulse(135000.0) #esse eu nao conhecia
	$Muse.apply_torque_impulse(forca * 15.0)
	$Muse/AnimatedSprite2D.set_frame(1)
	$Espera.stop()'''


	#novo
	$ui/ButtonChutar.set_visible(false)
	estado_atual = Estado.LANCADO
	$Line2D.visible = false
	$Noel/AnimatedSprite2D.play("default", 4.0, false)
	$Muse/Camera2D/ProgressBar.set_visible(false)
	
	var radianos := deg_to_rad(-angulo_graus)
	var direcao_chute := Vector2.from_angle(radianos)
	var forca_final = max(forca, 400.0)#caso nao apertem nada, 400
	$BotaoZ.visible = false
	$Muse/som_chute.play()
	$Muse/sons_muse.play()
	$Muse.apply_central_impulse(direcao_chute * forca_final * 1.6)
	$Muse.apply_torque_impulse(forca_final * 15.0)
	ja_caiu_uma_vez = true
	$Muse/AnimatedSprite2D.set_frame(1)
	$Espera.stop()


func _on_muse_body_entered(body: Node) -> void: #esse não foi
	#print("_on_muse_body_entered - gerente " + body.name)
	$Muse/Camera2D.treme()

func _on_muse_body_shape_entered(body_rid: RID, body: Node, body_shape_index: int, local_shape_index: int) -> void:
	#print("_on_muse_body_shape_entered - gerente " + body.name)
	#aqui vai ter audio?
	
	if ja_caiu_uma_vez:
		$Muse/som_batendo.play()
		$Muse/AnimatedSprite2D.set_frame(2)
		$Muse/Camera2D.treme(70.0)
		tocou_no_chao = true


func _on_button_2_pressed() -> void:
	#https://forum.godotengine.org/t/android-external-storage-permission/72211
	# $ui/cartao/Button2.visible = false
	await RenderingServer.frame_post_draw
	var imagem := get_viewport().get_texture().get_image()

	var nome_arquivo := "print_jogo_" + str(Time.get_unix_time_from_system()) + ".png"
	$ui/cartao/Button.set_visible(false)
	$ui/cartao/Button2.set_visible(false)
	$ui/cartao/Button3.set_visible(false) 
	
	await RenderingServer.frame_post_draw

	if OS.has_feature("web"):
		var buffer := imagem.save_png_to_buffer()
		JavaScriptBridge.download_buffer(buffer, nome_arquivo, "image/png")
		
	elif OS.get_name() == "Android":
		OS.request_permissions()
		var pasta_imagens := OS.get_system_dir(OS.SYSTEM_DIR_PICTURES)
		var caminho_completo := pasta_imagens.path_join(nome_arquivo)
		imagem.save_png(caminho_completo)
		
	else:
		var pasta_imagens := OS.get_system_dir(OS.SYSTEM_DIR_PICTURES)
		var caminho_completo := pasta_imagens.path_join(nome_arquivo)
		imagem.save_png(caminho_completo)

	#var imagem := get_viewport().get_texture().get_image()
	
	$ui/cartao/Button.set_visible(true)
	$ui/cartao/Button2.set_visible(true)
	$ui/cartao/Button3.set_visible(true)
	
func _on_button_pressed() -> void:
	get_tree().reload_current_scene()


func english() -> void:
	ingles = !ingles
	if ingles:
		$ui/cartao/FelizNatal.text = "Merry Christmas!"
		$ui/cartao/Label.text = 	"May you never run out of RAM 
		Kick everything bad far away!"
		$ui/cartao/Button3.text = "PT-BR"
	else:
		$ui/cartao/FelizNatal.text = "Feliz natal!"
		$ui/cartao/Label.text = "Que nunca te falte RAM!
Chute tudo que é ruim para longe!"
		$ui/cartao/Button3.text = "Imperial"
		$ui/cartao/Button3.text = "English"

func iniciar_carregamento() -> void:
	if estado_atual == Estado.MIRANDO:
		estado_atual = Estado.CARREGANDO
		$Muse/Camera2D/ProgressBar.visible = true
		$Espera.start()
		if eh_mobile:
			$ui/ButtonMirar.visible = false
			$ui/ButtonChutar.visible = true
		else:
			
			$BotaoZ.visible = true
			$BotaoZ.play()

func aumentar_forca() -> void:
	if estado_atual == Estado.CARREGANDO:
		forca = clamp(forca + 800.0, 0.0, FORCA_MAXIMA)
		$Muse/Camera2D/ProgressBar.set_value_no_signal(forca)

func _on_button_mirar_button_down() -> void:
	iniciar_carregamento()

func _on_button_chutar_button_down() -> void:
	aumentar_forca()
