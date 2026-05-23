extends CharacterBody2D

const SPEED := 400.0

func getDirY() -> float:
	return Input.get_action_strength("BaixoPlayer1") - Input.get_action_strength("CimaPlayer1")
	#Basicamente é: Ele vai retornar o valor selecionado em 0 ou 1, se eu apertar Baixo
	#ele vai rertonar o 1-0 já que não apertei o Cima, assim retornando o valor 1 para
	#a variavel direção, que quando ele coloca o valor dentro do Vector2 ele lê x=0 e y=1, 
	#que basicamente é ir para baixoS

func _physics_process(delta: float) -> void:
	var direção: Vector2=Vector2(0, getDirY())
	velocity = direção * SPEED
	
	move_and_slide()
	
	
