extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_botao_bolsa_a_pressed() -> void:
	$Inventario.show()
	

func _on_botao_bolsa_f_pressed() -> void:
	$Inventario.hide()
