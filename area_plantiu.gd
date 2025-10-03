extends Area2D

var terra_Plantavel = "não"



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
##parte que impede a criacao de are em cima de outra area ja existente
func _on_body_entered(body: Node2D) -> void:
	Dados.area_p = "sim"
	Dados.area_o = "sim"

func _on_body_exited(body: Node2D) -> void:
	Dados.area_p = "nao"
	Dados.area_o = "nao"
