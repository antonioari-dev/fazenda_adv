extends Node2D
##preparando cena para plantaçãi de milho
##preload serve para chamar uma cena externa de outro no

var node = preload("res://milho.tscn")
var nodeP = preload("res://area_plantiu.tscn")
var node3 = preload("res://madeira.tscn")
var Terra_Plantavel = "não"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	
	
	##animaçao iicila do NPC Plafi
	##$Area2D/fugindo1.play("parado")
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	##essa condiconal espera que um botão seja apertado e que a terra esja pronta 
	if Input.is_action_just_pressed("plantar") and Terra_Plantavel=="sim" and Dados.area_p == "sim" :
		if Dados.semente >= 1: 
			var instance = node.instantiate()
			##essa parte do código me diz o que fazer para chamar o outro no
			instance.position = $"cenário_grama/Fazendeira".position 
			add_child(instance)
			Dados.area_p = "nao"
		
	if Input.is_action_just_pressed("cavar") and Dados.area_o == "nao":
		var instanceP = nodeP.instantiate()
	##essa parte do código me diz o que fazer para chamar o outro no
		instanceP.position = $"cenário_grama/Fazendeira".position
		add_child(instanceP)
		Terra_Plantavel = "sim"
		
		
		
	if Dados.arvore_respau == "nao":
		var instance3 = node3.instantiate()
		instance3.position = $arvore_coletavel/ColorRect.position
		add_child(instance3)
		Dados.arvore_respau = "sim"
	
	

			
