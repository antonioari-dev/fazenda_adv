extends Label


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Dados.milho == 0:
		$"..".hide()
	if Dados.milho >= 1:
		$"..".show()
	text = str (Dados.milho)
	
	print(Dados.venda_milho)
	

func _on_botao_m_pressed() -> void:
	Dados.venda_milho = "sim																																																																																																																																																																																																																								"


func _on_botao_m_mouse_exited() -> void:
	Dados.venda_milho = "nao"
