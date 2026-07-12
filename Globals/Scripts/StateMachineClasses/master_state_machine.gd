extends RefCounted
class_name MasterStateMachine

var SubMachines: Dictionary = {
	
}
var current_machine: StateMachine
var current_machine_name: StringName = ""
var owner: Node3D = null #i dont think that making strict type for class is needed here
#but i generally dislike having empty class here and plan to use it for 3d characters only

func physics_update(delta: float):
	current_machine.physics_update(delta)


func input_handle(event: InputEvent):
	current_machine.input_handle(event)


func add_machine(name: StringName, machine: StateMachine):
	SubMachines[name.to_lower()] = machine
	#state.state_machine = self


func set_initial_machine(machine_name: StringName):
	change_machine(machine_name)


func change_machine(new_machine_name: StringName):
	if current_machine_name == new_machine_name:
		return
	if current_machine:
		current_machine.machine_exit()
	current_machine_name = new_machine_name.to_lower()
	current_machine = SubMachines.get(current_machine_name)
	if current_machine:
		current_machine.machine_enter()
	else:
		push_warning("no current_machine "+new_machine_name)


func get_current_machine_name()->StringName:
	return current_machine_name
