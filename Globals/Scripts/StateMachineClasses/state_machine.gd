extends RefCounted
class_name StateMachine

signal changed_state #currently used to switch animations speed. idk for later
signal machine_exited
signal machine_entered

var States: Dictionary = {
	
}
var current_state: StateInterface
var current_state_name: StringName = ""
var owner: Node3D = null #i dont think that making strict type for class is needed here
#but i generally dislike having empty class here and plan to use it for 3d characters only

func physics_update(delta: float):
	current_state.physics_update(delta)


func input_handle(event: InputEvent):
	current_state.input_handle(event)


func add_state(name: StringName, state: StateInterface):
	States[name.to_lower()] = state
	state.state_machine = self
	state.manual_init()


func set_initial_state(state_name: StringName): #meh
	change_state(state_name)


func change_state(new_state_name: StringName):
	if current_state_name == new_state_name:
		return
	var prev_state_name = current_state_name 
	if current_state:
		current_state.exit()
	current_state_name = new_state_name.to_lower()
	current_state = States.get(current_state_name)
	if current_state:
		current_state.enter(prev_state_name)
		changed_state.emit()
	else:
		push_warning("no current_state "+new_state_name)



func get_current_state_name()->StringName:
	return current_state_name


func machine_enter():
	machine_entered.emit()


func machine_exit():
	machine_exited.emit()
