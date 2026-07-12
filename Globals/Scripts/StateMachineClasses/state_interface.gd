extends RefCounted
class_name StateInterface

var state_machine: StateMachine 


func manual_init()->void:
	pass


func enter(_prev_state_name: StringName = ""):
	print("exiting ",_prev_state_name)
	pass


func exit():
	pass


func update():
	pass


func physics_update(_delta: float):
	pass


func input_handle(_event: InputEvent):
	pass
