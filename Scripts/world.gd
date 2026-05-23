extends Node2D

func _ready() -> void:
	$"UI/PontuaçãoPlayer1".text = str(Global.pontuacaoPlayer1)
	$"UI/PontuaçãoPlayer2".text = str(Global.pontuacaoPlayer2)
	

func _process(delta: float) -> void:
	$"UI/PontuaçãoPlayer1".text = str(Global.pontuacaoPlayer1)
	$"UI/PontuaçãoPlayer2".text = str(Global.pontuacaoPlayer2)
