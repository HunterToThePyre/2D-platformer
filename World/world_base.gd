extends Node2D

var SCROLL_SPEED_H := 50
var SCROLL_SPEED_V := 120

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	$ParallaxBackground/ParallaxLayer2.motion_offset.x += SCROLL_SPEED_H * delta
