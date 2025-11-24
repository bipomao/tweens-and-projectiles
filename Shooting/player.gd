extends Node2D

var can_shoot: bool = false
var aim_pos : Vector2

#@onready var bullet_scene = preload("res://scenes/bullet.tscn")
@onready var marker_2d: Marker2D = $Marker2D
@onready var shot_timer: Timer = $ShotTimer


func _input(event):
	if event is InputEventMouseMotion:
		update_rotation(event.position)

func setup(pos: Vector2):
	position = pos
	show()

func update_rotation(mouse_pos: Vector2):
	# Rotate with mouse
	look_at(mouse_pos)

func shoot():
	pass
	#var bullet = bullet_scene.instantiate()
	#bullet.setup(bullet_spawn_pos.global_transform)
	#get_tree().root.add_child(bullet)

func _on_shot_timer_timeout():
	can_shoot = false
