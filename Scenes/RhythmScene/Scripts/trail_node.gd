extends Path3D
class_name CachedPath

@export var path_follow: PathFollow3D

var cached_points = []
var cached_progress = []
var is_cached = false
var chached_x_position: float = INF
var estimatedRideTime: float = 1.5

func _ready() -> void:
	cache_path_points(float(1/(60*estimatedRideTime)))
	


func cache_path_points(precision: float = 0.01):
	cached_points.clear()
	cached_progress.clear()
	
	var progress = 0.0
	while progress <= 1.0:
		path_follow.progress_ratio = progress
		var pos = path_follow.global_position
		cached_points.append(pos)
		cached_progress.append(progress)
		progress += precision
	
	if cached_progress[-1] != 1.0:
		path_follow.progress_ratio = 1.0
		cached_points.append(path_follow.global_position)
		cached_progress.append(1.0)
		
	#is_cached = true
	#specified for this project
	chached_x_position = cached_points[-1].x

#func get_closest_point(player_pos: Vector3) -> Dictionary:
	#if not is_cached or cached_points.is_empty():
		#return {"progress": 0.0, "position": Vector3.ZERO, "distance": INF}
	#
	#var min_dist_squared = INF
	#var closest_index = 0
	#var closest_pos = cached_points[0]
	#
	#for i in range(cached_points.size()):
		#var pos = cached_points[i]
		#var dist_squared = player_pos.distance_squared_to(pos)
		#
		#if dist_squared < min_dist_squared:
			#min_dist_squared = dist_squared
			#closest_index = i
			#closest_pos = pos
	#
	#return {
		#"progress": cached_progress[closest_index],
		#"position": closest_pos,
		#"distance": sqrt(min_dist_squared)
	#}
