extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().create_timer(3.0).timeout
	$AnimatedSprite2D.play("Galo_andando")
	await get_tree().create_timer(3.0).timeout
	$AnimatedSprite2D.play("Galo_parado")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
