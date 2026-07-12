extends Node3D
class_name Lane

@export var my_path: CachedPath
@export var enabledLane: bool = true
var noteList: Array[Rider3D]

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func ride_on_a_trail(node_to_ride: Rider3D):
	if not node_to_ride.get_parent():
		add_child(node_to_ride)
	else:
		node_to_ride.reparent(self)
	noteList.append(node_to_ride)
	var nextStepTimer = Timer.new()
	node_to_ride.add_child(nextStepTimer)
	for index in range(my_path.cached_points.size()):
		var point = my_path.cached_points[index]
		node_to_ride.global_position = point
		nextStepTimer.start(0.001)
		var newPercent: float = float(index * 100 / (my_path.cached_points.size() - 1))
		node_to_ride.update_riding_percent(newPercent)
		if newPercent < 100.0:
			await nextStepTimer.timeout
		else:
			if noteList.has(node_to_ride):
				noteList.erase(node_to_ride)
			ManagerStorage.lanesManager.laneList[randi()%5].ride_on_a_trail(node_to_ride)
	nextStepTimer.queue_free()



func spawn_note(size_type: int, is_high: bool, note_type: Library.NOTE_TYPES):
	pass
