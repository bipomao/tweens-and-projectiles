extends Node2D

@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var marker_2d: Marker2D = $Marker2D

var tween : Tween

var mouse_over := false

const DURATION := 2


func _input(event: InputEvent) -> void:
	#if spacebar is pressed
	if event.is_action_pressed("Start"):
		tween_object()
	if event.is_action_pressed("ui_cancel"):
		tween.kill()
	#if we're pressing a mouse button
	if event is InputEventMouseButton:
		#and we're over the object
		if not mouse_over:
			return
		button_tween()

func tween_object() -> void:
	var new_tween : Tween = get_tree().create_tween()
	tween = new_tween
	new_tween.tween_property(sprite_2d, "position", marker_2d.position, DURATION)
	new_tween.tween_property(sprite_2d, "scale", Vector2(0, 0), DURATION)
	new_tween.tween_interval(1)
	new_tween.tween_property(sprite_2d, "scale", Vector2(1, 1), DURATION)
	new_tween.tween_callback(queue_free).set_delay(1)

func button_tween() -> void:
	var new_tween : Tween = get_tree().create_tween()
	new_tween.tween_property(sprite_2d, "scale", Vector2(.7, .7), 0.4)
	new_tween.parallel().tween_property(sprite_2d, "modulate", Color.GREEN, 0.4)
	new_tween.tween_property(sprite_2d, "scale", Vector2(1, 1), 0.4)
	
func set_mouse_over(value : bool):
	mouse_over = value

func _on_area_2d_mouse_entered() -> void:
	var new_tween : Tween = get_tree().create_tween()
	new_tween.tween_property(sprite_2d, "scale", Vector2(1.2, 1.2), 0.4)
	new_tween.tween_callback(set_mouse_over.bind(true))
	
func _on_area_2d_mouse_exited() -> void:
	var new_tween : Tween = get_tree().create_tween()
	new_tween.tween_property(sprite_2d, "scale", Vector2(1, 1), 0.4)
	new_tween.tween_callback(set_mouse_over.bind(false))
