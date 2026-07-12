extends StateInterface
class_name SI_Note

var owner_note: Rider3D


func manual_init()->void:
	super()
	if state_machine.owner is Rider3D:
		owner_note = state_machine.owner


func enter(_prev_state_name: StringName = ""):
	print("exiting ",_prev_state_name)
	pass


func exit():
	pass


func update():
	pass


func physics_update(_delta: float):
	if owner_note.ridingPercent <= 85:
		pass
	elif owner_note.ridingPercent == 100.0:
		pass
	else:
		pass


func input_handle(_event: InputEvent):
	pass
