extends Area2D
var terra = "não"
var plantar = "não"
var ja_planta = "não"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide()
	

	
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	##Mostra a quatidade de sementes de tomate
	
	pass
	if terra == "sim" and ja_planta=="não":
		##mostra o crescimento da plnta
		if Dados.semente >=1 and Input.is_action_just_released("ui_accept"):
			show()
			ja_planta="sim"
			Dados.semente -=1 
			$AnimatedSprite2D.frame = 0 
			await get_tree().create_timer(3.0).timeout
			$AnimatedSprite2D.frame = 1
			await get_tree().create_timer(3.0).timeout
			$AnimatedSprite2D.frame = 2
			await get_tree().create_timer(3.0).timeout
			$AnimatedSprite2D.frame = 3
			await get_tree().create_timer(3.0).timeout
			$AnimatedSprite2D.frame = 4
			await get_tree().create_timer(3.0).timeout
			$AnimatedSprite2D.frame = 5
			ja_planta="não"
			$"../Borboleta/borboleta".play("Voando")

##altoriza o plantiu naquela terra
func _on_body_entered(body: Node2D) -> void:
	terra ="sim"
	
##não altoriza o platiu naquela area
func _on_body_exited(body: Node2D) -> void:
	terra= "não"
