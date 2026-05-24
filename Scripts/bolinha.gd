extends CharacterBody2D

const SPEED := 300.0;

var numeroAleatorio = RandomNumberGenerator.new()

func resetarBola(): #reseta a bola pro centro da tela e da uma nova direção aleatória
	#centro da tela
	position = Vector2(320,160)
	
	# direção aleatória
	var x = numeroAleatorio.randf_range(-1.0, 1.0)
	var y = numeroAleatorio.randf_range(-1.0, 1.0)

	velocity = Vector2(x, y).normalized() * SPEED

func _ready() -> void: #essa função é pra algo acontecer no instante em que o jogo inicia
	var numeroAleatorio = RandomNumberGenerator.new()
	resetarBola()


func _physics_process(delta: float) -> void:
	var colisao := move_and_collide(velocity * delta)
	#basicamente a bola vai se mover com a velocidade que está definida e vai retornar
	#se teve uma colisão ou não
	
	if colisao:
		var normal := colisao.get_normal() 
		#é basicamente pra que direção a superfície da colisão está apontando
		velocity = velocity.bounce(normal) * 1.03
		#pega minha velocidade atual e rebate ela usando a direção da superfície atingida
		#e aumenta a velocidade



func _on_parede_player_1_body_entered(body: Node2D) -> void:
	if body == self: #tentando corrigir o bug, a bola começava sumindo
		Global.pontuacaoPlayer2 += 1
		resetarBola()


func _on_parede_player_2_body_entered(body: Node2D) -> void:
	if body == self: #tentando corrigir o bug, a bola começava sumindo
		Global.pontuacaoPlayer1 += 1
		resetarBola()
