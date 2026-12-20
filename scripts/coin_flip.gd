extends Node


var coin_flip = RandomNumberGenerator.new()
var coin_flip_result = null

func _ready() -> void:
	queue_free()
	

func _on_button_pressed() -> void:
	coin_flip.randomize()
	coin_flip_result = coin_flip.randi_range(0,1)
	
	if coin_flip_result == 0:
		print ('Head!')
	else:
		print ('Tail!')
