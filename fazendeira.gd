extends CharacterBody2D

var retorna_vidaNPC = "nao"
var pode_coletar = "nao"
var forjar = "nao"
var pode_vender = "nao"
var pet = 2
const SPEED = 80.0
const JUMP_VELOCITY = -100.0


func _ready() -> void:
	pass # Replace with function body.
	##$"../../Segura_Infor/caixa_dialogo/Sprite2D".hide()
	
func _physics_process(delta: float) -> void:
	
	pass
	if retorna_vidaNPC == "sim":
		$"../../Area2D".show()
		$"../../Area2D/fugindo1".play("parado")		
	
		
	##forjando o ferro
	if Input.is_action_just_released("forjar") and Dados.madeira >= 5 and Dados.rocha >= 3 and forjar == "sim":
		Dados.madeira -= 5
		Dados.rocha -= 3
		$"../../Segura_Infor/caixa_dialogo/Sprite2D".show()
		$"../../Segura_Infor/caixa_dialogo/Forjando_ferro/AnimationPlayer".play("forjar")
		await get_tree().create_timer(10.0).timeout
		Dados.ferro += 1
		$"../../Segura_Infor/caixa_dialogo/Sprite2D".hide()
		$"../../Segura_Infor/caixa_dialogo/Forjando_ferro".hide()
		
		
	##funcao para vender com Plufi
	if Dados.venda_milho == "sim" and pode_vender == "sim" and Dados.milho >=1:
		Dados.milho -= 1 
		Dados.dinheiro += 2
	##configuraçoes para o deslocamento da perssonagem
	var direcao = Input.get_vector("left","right","up","dowm")
	
	if Input.is_action_pressed("left") || Input.is_action_pressed("right"):
		direcao.y = 0
	elif Input.is_action_pressed("up") || Input.is_action_pressed("dowm"):
		direcao.x = 0
		
	else:
		direcao = Vector2.ZERO
		$AnimatedSprite2D.play("parada")
	direcao = direcao.normalized()
	velocity = (direcao * SPEED)


	
	##opções para movimentar o perssonagem
	if Input.is_action_pressed("ui_left"):
		$AnimatedSprite2D.play("andando_L")
	if Input.is_action_pressed("ui_right"):
		$AnimatedSprite2D.play("andando_R")	

		
	

	
	move_and_slide()	
		
##função para pegar as sementes
func _on_sementes_body_entered(body: Node2D) -> void:
	Dados.semente +=1
	Dados.dinheiro -= 0.5 
	
func _on_sementes_body_exited(body: Node2D) -> void:
	pass
	
	
##faz a perssonagem ser madada para uma outra cena
func _on_porta_body_entered(body: Node2D) -> void:
	
	get_tree().change_scene_to_file.bind("res://interior_casa.tscn").call_deferred()
	##essa funcao serve para transpostada para uma novo local dentro da propria cena
	##codigo
	## position = $"../../ColorRect".positon

##Volta para cena principal
func _on_porta_saida_body_entered(body: Node2D) -> void:
	
		##Porta dentro de casa para saida
		get_tree().change_scene_to_file.bind("res://principal.tscn").call_deferred()

##Dialogo com armario
func _on_armario_body_entered(body: Node2D) -> void:
	$"../Armario2".show()
	##$"../Armario2".text = str("Esse armario esta fechado")
	$"../Armario2/AnimationPlayer".play("ani_armario")


func _on_armario_body_exited(body: Node2D) -> void:
	$"../Armario2".hide()



##funçao para vender com Plufi
func _on_pluf_body_entered(body: Node2D) -> void:
	$"../../Segura_Infor/caixa_dialogo/Sprite2D".show()
	$"../../Segura_Infor/caixa_dialogo/Label".show()
	$"../../Segura_Infor/caixa_dialogo/Label/AnimationPlayer".play("NPC_Fala")
	pode_vender = "sim"
	
func _on_npc_plufi_body_exited(body: Node2D) -> void:
	$"../../Segura_Infor/caixa_dialogo/Label".hide()
	$"../../Segura_Infor/caixa_dialogo/Sprite2D".hide()
	pode_vender = "nao"
	
	
##Interaçao com o NPC Plafi
func _on_area_2d_body_entered(body: Node2D) -> void:
	$"../../Area2D/fugindo1/Fugindo".play("andando_L")

func _on_area_2d_body_exited(body: Node2D) -> void:
		$"../../Area2D/fugindo1".play("morrendo")
		await get_tree().create_timer(3.0).timeout
		$"../../Area2D/fugindo1".hide()
		Dados.dinheiro += 5
		retorna_vidaNPC = "sim"
		
		
		
		

##interaçao com a raposa
func _on_raposa_body_exited(body: Node2D) -> void:

	$"../../Raposa/AnimationPlayer".play("arisca")
	await get_tree().create_timer(5.0).timeout
	$"../../Raposa/AnimationPlayer".play("raivosav")
	await get_tree().create_timer(3.0).timeout
	$"../../Raposa/AnimationPlayer".play("andando")
	
	

##entrando no pantano
func _on_passagem_pantano_body_entered(body: Node2D) -> void:
	position = $"../../ColorRect".position

##saindo do pantano para cena principal
func _on_passagem_faz_body_entered(body: Node2D) -> void:
	get_tree().change_scene_to_file.bind("res://principal.tscn").call_deferred()

##entrando na casa da vo
func _on_porta_vo_body_entered(body: Node2D) -> void:
	position =$"../../Sala_Vo".position

##saindo da casa da vo
func _on_porta_vo_saida_body_entered(body: Node2D) -> void:
	position =$"../../Casa_Vo".position
	
	

##animacao da placa da casa do ferreiro
func _on_casa_ferreiro_body_entered(body: Node2D) -> void:
	$"../../Segura_Infor/caixa_dialogo/Casa_Ferreiro2".show()
	$"../../Segura_Infor/caixa_dialogo/Sprite2D".show()
	$"../../Segura_Infor/caixa_dialogo/Casa_Ferreiro2/AnimationPlayer".play("Ferrreiro")
	
func _on_casa_ferreiro_body_exited(body: Node2D) -> void:
	$"../../Segura_Infor/caixa_dialogo/Sprite2D".hide()
	$"../../Segura_Infor/caixa_dialogo/Casa_Ferreiro2".hide()

##area onde surge a lista para forjar os materiais
func _on_forja_body_entered(body: Node2D) -> void:
	forjar = "sim"
	$"../../Forja/CollisionShape2D/inventario_forja".show()
	$"../../Forja/CollisionShape2D/inventario_forja/AnimationPlayer".play("lista")


func _on_forja_body_exited(body: Node2D) -> void:
	$"../../Forja/CollisionShape2D/inventario_forja".hide()
	

	
	
	
	
	
	
	
	
