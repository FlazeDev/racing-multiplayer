class_name InputComponent
extends Node

var speedInput := 0.0
var turnInput := 0.0
func update(delta:float):
	speedInput = Input.get_axis("Forward", "Backward")
	turnInput = Input.get_axis("Right", "Left")
