extends Timer
class_name FotomatonTimer

@export var progress_bar: ProgressBar


func _process(_delta: float) -> void:
	progress_bar.value = get_progress()


func get_progress() -> float:
	if is_stopped():
		return 0.0
	return 1.0 - time_left / wait_time
