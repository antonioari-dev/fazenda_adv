extends Area2D
var node3 = preload("res://madeira.tscn")
var perto_madeira = 'nao'

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if Input.is_action_just_released("Colher") and perto_madeira == 'sim':
		Dados.madeira += 1
		queue_free()
	


func _on_body_entered(body: Node2D) -> void:
	perto_madeira = 'sim'


func _on_body_exited(body: Node2D) -> void:
	perto_madeira = 'nao'
