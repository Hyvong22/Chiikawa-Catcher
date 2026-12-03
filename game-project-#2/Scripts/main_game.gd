extends Node2D

var score = 0
var onigiri_scene = preload("res://Scenes/Onigiri.tscn")

func _on_timer_timeout() -> void:
	var onigiri = onigiri_scene.instantiate()
	onigiri.position = Vector2(randf_range(50, 1100), -50)
	add_child(onigiri)

func update_score():
	score += 1
	$Score.text = "Score: " + str(score)
