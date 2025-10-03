extends Label


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Dados.madeira == 0:
		$"..".hide()
	if Dados.madeira >= 1:
		$"..".show()
		text = str (Dados.madeira)
