extends CanvasLayer

var SCROLL_SPEED_H := 50
var SCROLL_SPEED_V := 120

func _on_start_game_pressed() -> void:
	GlobalVars.score = 0
	if not GlobalVars.hi_score:
		GlobalVars.hi_score = 0
	get_tree().change_scene_to_file("res://World/world_1.tscn")

func _on_exit_pressed() -> void:
	get_tree().quit()


func _on_hi_score_pressed() -> void:
	get_tree().change_scene_to_file("res://Menu/hall_of_fame.tscn")

func _process(delta: float) -> void:
	$ParallaxBackground.scroll_offset.x += SCROLL_SPEED_H * delta
	$ParallaxBackground.scroll_offset.y += SCROLL_SPEED_V * delta
