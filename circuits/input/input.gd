extends Node2D
var hovering:bool = false
var selected:bool = false
var state:State.state = State.state.NULL
var initial_position:Vector2 = position
var initial_mouse_position:Vector2 = Vector2.ZERO

func update_sprite():
	if state == State.state.NULL:
		$Sprite2D.texture = load("res://circuits/input/Neutral.png")
	elif state == State.state.PLUS:
		$Sprite2D.texture = load("res://circuits/input/Positive.png")
	elif state == State.state.MINUS:
		$Sprite2D.texture = load("res://circuits/input/Negative.png")

func _input(event):
	if (event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT && hovering):
		state=State.unsigned_int_to_state((State.state_to_unsigned_int(state)+1)%3)
		print(State.state_to_str(state))
		initial_position = position
		initial_mouse_position = get_viewport().get_mouse_position()
		selected = true
		update_sprite()
	if (event is InputEventMouseButton and not event.pressed and event.button_index == MOUSE_BUTTON_LEFT):
		selected=false
		
func _process(delta):
	if selected:
		position=initial_position+get_viewport().get_mouse_position()-initial_mouse_position


func _on_area_2d_mouse_entered():
	hovering=true

func _on_area_2d_mouse_exited():
	hovering=false
