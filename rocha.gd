extends Area2D

var perto_rocha = 'nao'
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if Input.is_action_just_released("Colher") and perto_rocha == 'sim':
		Dados.rocha += 1
		queue_free()
		

func _on_body_entered(body: Node2D) -> void:
	perto_rocha = 'sim'

func _on_body_exited(body: Node2D) -> void:
	perto_rocha = 'nao'
