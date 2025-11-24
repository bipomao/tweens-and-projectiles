extends Sprite2D

func _ready() -> void:
	pass

func _input(_event: InputEvent) -> void:
	var dice_roll = roll_dice()
	change_to_new_scene(dice_roll)

func roll_dice() -> int:
	return randi_range(1, 6)

func change_to_new_scene(result):
	if result > 5:
		print("going to 1")
	else:
		print("going to 1")
