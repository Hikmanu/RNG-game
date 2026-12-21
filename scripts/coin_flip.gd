extends Node

@onready var coin_animation = $Coin
var coin_flip = RandomNumberGenerator.new()
var coin_flip_result = null
var user_choice = 0
signal coin_face
signal user_made_choice
signal appear
signal disappear
# Head is 0. Tail is 1

	#Setting the coin face to head. might improve this later on
func _ready() -> void:
	coin_animation.play("Idle")
	user_made_choice.connect(RollingSystem)
	$Coin.global_position = Vector2(575,250)

	#User choice
func _on_head_pressed() -> void:
	user_choice = 0
	print (user_choice)
	user_made_choice.emit()
	disappear.emit(button_disappear())
	
func _on_tail_pressed() -> void:
	user_choice = 1
	print (user_choice)
	user_made_choice.emit()
	disappear.emit(button_disappear())

#The rolling system
func RollingSystem() -> void:
	coin_flip.randomize()
	coin_flip_result = coin_flip.randi_range(0,1)
	
	coin_animation.play("Flip_Starts")
	await coin_animation.animation_finished
	
	for i in range(0, 4): 
		coin_animation.play("Flipping")
		await coin_animation.animation_finished
	
	if coin_flip_result == 0:
		coin_animation.play("Head_Reveals")
		await coin_animation.animation_finished
		coin_animation.play("Head_Reveals_Idle")
		print ("You Rolled Head!")
	else:
		coin_animation.play("Tail_Reveals")
		await coin_animation.animation_finished
		coin_animation.play("Tail_Reveals_Idle")
		print ("You Rolled Tail!")
	coin_face.emit(Coin_Condition())
	appear.emit(button_appear())
	
	#disappearing and appearing the button
func button_disappear():
	$Coin/Head.visible = false
	$Coin/Tail.visible = false
		
func button_appear():
	$Coin/Head.visible = true
	$Coin/Tail.visible = true

#Condition, In favour or Disfavour
func Coin_Condition():
	if user_choice == coin_flip_result:
		$Coin/Conditon.text = "In favour"
		$Coin/Conditon.modulate = Color.GREEN
	else:
		$Coin/Conditon.text = "Disfavour"
		$Coin/Conditon.modulate = Color.RED
