extends Control

@onready var video = $VideoStreamPlayer

func _ready():
	video.loop = true
	video.play()

func _on_button_iniciar_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/login/Login.tscn")
func _on_btn_musica_pressed():
	Global.toggle_musica()
	if Global.musica_player.playing:
		$BtnMusica.text = "🔊"
	else:
		$BtnMusica.text = "🔇"


func _on_buttontuto_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/Tutoria.tscn")
