extends SI_Note
class_name SI_Note_Long


func enter(_prev_state_name: StringName = ""):
	print("exiting ",_prev_state_name)
	pass


func exit():
	pass


func update():
	pass


func input_handle(_event: InputEvent):
	pass


func physics_update(_delta: float):
	if owner_note.ridingPercent >= 60:
		state_machine.change_state("closeRangeState")
