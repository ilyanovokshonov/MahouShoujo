extends Sprite3D
class_name Rider3D


@export var noteWidth: int = 1 # i feel like ill just make prefabs
var ridingPercent: float = -INF
var mostLeftLane: Lane
var myLanes: Array[Lane] = []
#STATE MACHINES
var ridingStateMachine: StateMachine #stateMachine for location on lane



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	ridingSM_init()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _physics_process(delta: float) -> void:
	ridingStateMachine.physics_update(delta)

func update_riding_percent(newRidingPercent: float = -INF):
	ridingPercent = newRidingPercent
	#print(ridingPercent)


func ridingSM_init():
	ridingStateMachine = StateMachine.new()
	ridingStateMachine.owner = self
	ridingStateMachine.add_state("longRangeState", SI_Note_Long.new())
	ridingStateMachine.add_state("closeRangeState", SI_Note_InRange.new())
	ridingStateMachine.set_initial_state("longRangeState")
