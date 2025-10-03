extends Area2D

var arvore_perto = "nao"
var arvore_cortada = "nao"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("cortar") and arvore_perto == "sim" and arvore_cortada == "nao":
		$AnimatedSprite2D.play("cortada")
		await get_tree().create_timer(1.0).timeout
		Dados.arvore_respau = "nao"
		arvore_cortada = "sim"
		await get_tree().create_timer(15.0).timeout
		$AnimatedSprite2D.play("arvore_normal")
		arvore_cortada = "nao"
		
		
		


func _on_body_entered(body: Node2D) -> void:
	arvore_perto = "sim"
	

func _on_body_exited(body: Node2D) -> void:
	arvore_perto = "nao"
