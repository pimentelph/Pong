extends Node2D

func _ready() -> void:
	Global.pontuacaoPlayer1 = 0
	Global.pontuacaoPlayer2 = 0
	$"UI/PontuaçãoPlayer1".text = str(Global.pontuacaoPlayer1)
	$"UI/PontuaçãoPlayer2".text = str(Global.pontuacaoPlayer2)
	

func _process(delta: float) -> void:
	$"UI/PontuaçãoPlayer1".text = str(Global.pontuacaoPlayer1)
	$"UI/PontuaçãoPlayer2".text = str(Global.pontuacaoPlayer2)


func _on_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://Scripts/menu.tscn")


func _on_restart_pressed() -> void:
	get_tree().reload_current_scene()
