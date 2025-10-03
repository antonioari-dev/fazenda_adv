extends ColorRect


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$".".hide()
	$paiol.hide()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
##funcao para invocar o inventario na tela

func _input(event: InputEvent) -> void:
	pass


func _on_botao_paiol_pressed() -> void:
	$paiol.show()
