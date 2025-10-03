extends Node
var pre = 2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:


	pass


func _on_gato_menino_body_entered(body: Node2D) -> void:
	var aleatorio = randi_range(1,6)
	if aleatorio == 1:
		$Gato_Menino/AnimationPlayer.play("Gato_Andando")
		await get_tree().create_timer(15.0).timeout
		pre = 1
	if aleatorio == 2:
		$Gato_Menino/AnimationPlayer.play("Gato_Deitado")
		await get_tree().create_timer(5.0).timeout
		pre = 1
	if aleatorio == 3:
		$Gato_Menino/AnimationPlayer.play("Gato_deitado")
		await get_tree().create_timer(5.0).timeout
		pre = 1
	if aleatorio == 4:
		$Gato_Menino/AnimationPlayer.play("Gato_Lambendo")
		await get_tree().create_timer(5.0).timeout
		pre = 1	
	if aleatorio == 5:
		$Gato_Menino/AnimationPlayer.play("Gato_Lambendo_Orelha")
		await get_tree().create_timer(5.0).timeout
		pre = 1	
	if aleatorio == 6:
		$Gato_Menino/AnimationPlayer.play("Gato_parado")
		await get_tree().create_timer(5.0).timeout
		pre = 1
		
		if pre ==1:
			$Gato_Menino/AnimationPlayer.play("Gato_Andando")
			await get_tree().create_timer(5.0).timeout
		$Gato_Menino/AnimationPlayer.play("Gato_Deitado")
		await get_tree().create_timer(5.0).timeout
		$Gato_Menino/AnimationPlayer.play("Gato_parado")
		await get_tree().create_timer(5.0).timeout
		$Gato_Menino/AnimationPlayer.play("Gato_deitado")
		await get_tree().create_timer(5.0).timeout
		$Gato_Menino/AnimationPlayer.play("Gato_Lambendo")
		await get_tree().create_timer(5.0).timeout
		$Gato_Menino/AnimationPlayer.play("Gato_Lambendo_Orelha")
		await get_tree().create_timer(5.0).timeout	
				
		
		
		
	
