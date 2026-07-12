extends SI_Note
class_name SI_Note_InRange

var original_scale: Vector3 = Vector3.INF

func enter(_prev_state_name: StringName = ""):
	print("exiting ",_prev_state_name)
	original_scale = owner_note.scale
	owner_note.scale = Vector3(2, 2, 2)


func exit():
	owner_note.scale = original_scale


func update():
	pass


func input_handle(_event: InputEvent):
	pass


func physics_update(_delta: float):
	if owner_note.ridingPercent < 60 or owner_note.ridingPercent == 100:
		state_machine.change_state("longRangeState")
