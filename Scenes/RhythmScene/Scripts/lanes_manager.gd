extends Node3D
class_name LanesManager


@export var playerCharacter: Sprite3D
var laneList: Array[Lane] = []
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	ManagerStorage.lanesManager = self
	for child in get_children():
		if child is Lane:
			laneList.append(child)
	laneList.sort_custom(sort_by_x)
	stick_char_to_lane()
	#testStick()
	for i in range(7):
		var newNote = load("res://Scenes/RhythmScene/Prefabs/note_prefab.tscn").instantiate()
		laneList[randi()%laneList.size()].ride_on_a_trail(newNote)
		await get_tree().create_timer(0.3).timeout
	#ride_on_a_trail()
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func sort_by_x(a: Lane, b: Lane):
	return a.my_path.chached_x_position < b.my_path.chached_x_position


func stick_char_to_lane(laneID: int = laneList.size()/2, character: Sprite3D = playerCharacter):
	if laneList[laneID].enabledLane:
		character.global_position.x = laneList[laneID].my_path.chached_x_position
		


func testStick():
	await get_tree().create_timer(1).timeout
	stick_char_to_lane(randi()%laneList.size())
	testStick()
